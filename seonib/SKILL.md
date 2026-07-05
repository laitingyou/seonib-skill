---
name: seonib
description: Operate the seonib HTTP API. List a user's connected integrations, generate a blog cover image from a keyword, read the user's 品牌空间, and publish agent-generated blog content to connected platforms (WordPress, Shopify, Shopline, Shoplazza, Wix, api-post). Use this whenever the user asks to publish content they generated to a platform, check which platforms are connected, create a blog cover image, or read their brand settings.
---

# seonib skill

This skill lets you drive the **seonib** REST API on behalf of a signed-in
console user. It exposes four capabilities:

| # | Capability | Method & Path |
|---|------------|---------------|
| 1 | 获取用户集成平台 (list integrations) | `GET  /api/v1/integrations` |
| 2 | 生成博客封面 (generate blog cover) | `POST /api/v1/genImageV2` |
| 3 | 获取我的品牌空间 | `GET  /api/v1/brandAi` |
| 4 | 发布生成的内容 (publish agent-generated content inline) | `POST /api/v1/publishContent` |

## Decision Matrix

| User says… | Action |
|---|---|
| "publish this content I generated" / "发布这段内容" | Fetch `brand-ai` → generate content (with links/images/products) → review → `publish-content` |
| "generate a cover" / "生成封面" | Ask keyword if missing → `gen-cover` |
| "what sites are connected" / "已连接平台" | `integrations` |
| "show my brand" / "品牌空间" | `brand-ai` |

## 0. Prerequisites — auth & base URL

Every endpoint requires a console **JWT**. Before calling anything, make sure you have:

- `SEO_BASE_URL` — API origin. Defaults to `https://api.seonib.com` (production); override only
  for local/staging. The helper script applies this default automatically.
- `SEO_TOKEN` — a valid JWT from the console login. **First time?** Open **https://app.seonib.com**
  in a browser, log in, and copy your token from the console's **API Token** page; then run
  `bash skills/seonib/scripts/seo.sh login` and paste it. It's cached to
  `~/.config/seonib/token` (mode 600) so you only do this once — **no environment variables
  needed**. The script resolves the token as: `SEO_TOKEN` env var (optional override) → cache
  file → interactive prompt (TTY only). If no token is available and the script can't prompt,
  **ask the user** through the agent UI (see Interactive User Input).

Auth is sent as `Authorization: Bearer <SEO_TOKEN>`.
(The server also accepts `?_token=<jwt>` as a query param or a `token` cookie, but prefer the
Bearer header.)

### Standard response envelope

All handlers respond with the same shape:

```jsonc
// success
{ "message": "success", "data": <any>, "code": 0, "errorCode": 0 }

// failure
{ "message": "<error msg>", "code": -1, "errorCode": <int> }   // no `data` field
```

Treat `code != 0` as an error and surface `message` to the user.

### Two ways to call

**A. Helper script** (recommended — same behavior on every agent):

```bash
# One-time: save your JWT (interactive prompt, cached to ~/.config/seonib/token, mode 600).
bash skills/seonib/scripts/seo.sh login

# Then call any capability — token is read from the cache, an env var, or a prompt (if TTY).
bash skills/seonib/scripts/seo.sh <command> [arg]
```

Commands: `login` · `integrations` · `brand-ai` · `gen-cover '<json>'` · `publish-content '<json>'`

**B. Raw curl** — see each capability below for the exact request.

---

## 1. 获取用户集成平台 — `GET /api/v1/integrations`

List every integration connected by the current user's team.

**Request:** no params.

**Response `data`:** array of `ConsoleIntegration`:

```jsonc
[
  {
    "id": 7,
    "name": "My WordPress",
    "desc": "",
    "type": "wordpress",          // platform type — use this value in integrationStr
    "platform": "wordpress",
    "teamId": 3,
    "uid": 11,
    "state": 1,                   // 1 = configured/active, 0 = incomplete
    "config": { ... },            // platform-specific; do not modify blindly
    "handle": "",
    "instanceId": "",
    "accessToken": "...",
    "refreshToken": "...",
    "expireTime": 0,
    "scope": "",
    "createdAt": 1719900000000,
    "updatedAt": 1719900000000
  }
]
```

Only integrations with `state == 1` can be publish targets. If a needed platform has
`state == 0`, tell the user to finish configuring it in the console.

```bash
bash skills/seonib/scripts/seo.sh integrations
```

---

## 2. 生成博客封面 — `POST /api/v1/genImageV2`

Generate a 1536×1024 WebP blog cover from a keyword. The service translates the keyword to
English internally, so a Chinese keyword is fine. **Deducts image credits** from the team.

**Request body:**

```json
{ "keyword": "sustainable fashion tips" }
```

**Response `data`:** a string — the OSS URL of the generated image, e.g.
`"https://.../runware/xxxx.webp"`.

> ⚠️ **Known quirk:** if image generation fails, the handler still returns HTTP 200 with
> `data: ""` (empty string) instead of an error. **Treat an empty `data` as a failure** and
> report it; do not present an empty string as a successful cover URL. (Credit-deduction errors
> are returned normally as failures.)

```bash
bash skills/seonib/scripts/seo.sh gen-cover '{"keyword":"sustainable fashion tips"}'

# raw:
curl -sS -X POST "$SEO_BASE_URL/api/v1/genImageV2" \
  -H "Authorization: Bearer $SEO_TOKEN" \
  -H "Content-Type: application/json" \
  --data '{"keyword":"sustainable fashion tips"}'
```

**Display the cover:** after generating, show the image to the user with markdown —
`![cover](<url>)` — not just the raw URL (also keep the URL copyable). New covers are served as
`image/webp`, so they render in GUI/IDE agents.

---

## 3. 获取我的品牌空间 — `GET /api/v1/brandAi`

Read the current team's 品牌空间. This is the **primary context source for content
generation** — `bigJson` holds brand information, products, internal links, external links, media
assets (images/videos), and SEO settings. **Before generating a blog, fetch `brand-ai` and use
these assets to enrich the content** (insert relevant internal/external links, images, videos,
and product references).

**Request:** no params. Scoped to the current user's team.

**Response `data`:** `ConsoleBrandAi`:

```jsonc
{
  "id": 5,
  "teamId": 3,
  "uid": 11,
  "bigJson": { /* 品牌空间配置 */ },
  "createdAt": 1719900000000,
  "updatedAt": 1719900000000
}
```

If the team has never set up 品牌空间, the server returns HTTP 404 with `message: "Brand ai not
found"`. When generating content, **do not block on this** — tell the user 品牌空间 yields
higher-quality blogs (auto-inserts their links, images, videos, products), suggest configuring
it in the Seonib Console, then proceed without enrichment.

```bash
bash skills/seonib/scripts/seo.sh brand-ai
```

---

## 4. 发布生成的内容 — `POST /api/v1/publishContent`

Publish **agent-generated blog content** directly to the user's connected integrations — without
needing a pre-existing seonib blog. Use this when the blog was generated in Codex/Claude (the
content is in the request body, not in seonib's database). The server stages the content to OSS
internally (the agent does no staging) and reuses seonib's integration publish pipeline.

**Request body:**

```jsonc
{
  "integrationStr": "wordpress",              // required, comma-separated platform types
  "blog": {
    "title": "Sustainable Fashion Tips",       // required
    "content": "# Sustainable Fashion\n\n...", // required, Markdown (or HTML if contentFormat="html")
    "desc": "A short summary",                 // optional
    "cover": "https://.../cover.webp",         // optional
    "slug": "sustainable-fashion-tips",        // optional, auto-generated from title if omitted
    "lang": "en",                              // optional (wix reads this)
    "author": "Jane",                          // optional
    "seo": {                                   // optional
      "title": "...", "description": "...", "keywords": "..."
    },
    "contentFormat": "markdown"                // optional, "markdown" (default) | "html"
  }
}
```

**`integrationStr` platform types** (must already be configured, see capability 1):
`api-post`, `wordpress`, `shopline`, `shopify`, `shoplazza`, `wix`.

**Behavior:**
- `content` is staged to OSS server-side. `contentFormat:"html"` uploads as `.html` (passed through
  unchanged); `markdown` uploads as `.md` and is converted to HTML by the platform (matches the
  blog-generation pipeline). Prefer Markdown.
- **No seonib blog row is created** (publish-only). **No scheduling** — always immediate.
- **Success = dispatched.** `Publish` returns `nil` once configs are valid and the per-platform
  goroutines have run; per-platform HTTP delivery errors are logged server-side, not returned.
  On a config-incomplete error, finish setup in the console first.
- Requires a non-`free` user level.

**Response `data`:** `{ "ossLink": "<oss url>", "slug": "<slug>" }`.

**Example:**

```bash
bash skills/seonib/scripts/seo.sh publish-content \
  '{"integrationStr":"wordpress","blog":{"title":"Sustainable Fashion Tips","content":"# Sustainable Fashion\n\n...","slug":"sustainable-fashion-tips"}}'

# raw:
curl -sS -X POST "$SEO_BASE_URL/api/v1/publishContent" \
  -H "Authorization: Bearer $SEO_TOKEN" \
  -H "Content-Type: application/json" \
  --data '{"integrationStr":"wordpress","blog":{"title":"...","content":"# ..."}}'
```

**Publishing workflow:**

1. Ensure authentication (`seo.sh login` or a cached token).
2. List integrations (`integrations`) to see connected platforms and their `type`.
3. Verify the selected platform(s) have `state == 1` (active). If not, ask the user to finish
   setup in the console.
4. **Fetch brand-ai (`brand-ai`) and use it as context to generate the blog content.** Use the
   品牌空间 internal links, external links, images, videos, and products to enrich the blog —
   insert them where relevant. **If brand-ai returns 404, do not block** — tell the user that
   configuring 品牌空间 produces higher-quality blogs (auto-inserts their links, images, videos,
   products), suggest setting it up in the Seonib Console, then proceed without enrichment.
5. Collect the generated blog's `title` and `content` (Markdown), plus any optional fields
   (`desc`, `cover`, `slug`, `lang`, `tags`, `author`, `seo`).
6. **Review with the user before publishing.** Show a summary of the payload — **every field
   below, marking empty ones as "未设置"; do not silently omit any (including `author` and SEO)**:
   - 平台 (`integrationStr`)
   - 标题 (`title`)
   - `slug`
   - 摘要 (`desc`)
   - 封面 (`cover`)
   - 标签 (`tags`)
   - 语言 (`lang`)
   - **作者 (`author`)**
   - **SEO 源信息** — `seo.title` / `seo.description` / `seo.keywords`
   - 内容格式 (`contentFormat`)
   - 正文长度 (e.g. "~4,200 chars, Markdown") — **do NOT print the full `content`**

   Then ask: "要补充或修改什么吗？可以补充，或跳过直接发布。"
   - If the user wants to补充 → update those fields, then re-confirm (still without dumping content).
   - If the user says skip / publish → go to step 7.
7. Call `publish-content` with `integrationStr` and the `blog` object.
8. Report success (`{ossLink, slug}`, `code: 0`) or the specific error. Note that success means
   dispatched, not guaranteed delivery (per-platform errors are server-side logs).

---

## Interactive User Input

When any required input is missing, **do not guess**. Ask the user, wait for the answer, then
continue. Combine related questions into a single interaction whenever possible. After receiving
answers, proceed automatically without asking for extra confirmation — except for outward-facing
actions like publishing, where you must review with the user first (see Publish Blog).

### Authentication

If no valid `SEO_TOKEN` is available (env, cache, or interactive prompt), **do not just tell the
user to "run login" — they won't know where the token comes from, and `seo.sh login` does not
generate a token; it only saves one the user already has.** Walk them through it:

1. Open **https://app.seonib.com** in a browser and log in to the Seonib Console.
2. Open the **API Token** page (linked in the console; it shows the token with a copy button) and
   copy it.
3. In a terminal, run:
   ```bash
   bash skills/seonib/scripts/seo.sh login
   ```
   and paste the token when prompted. It's cached (mode 600), so this is only needed once.

Or, if the user prefers, they can paste the JWT directly into the chat.

If the helper script cannot prompt interactively (no TTY), ask for the token through the agent
UI. Do not invent or reuse an expired token.

### Publish Blog

Use `publish-content` (capability 4) to publish agent-generated content. Make sure every required
input is available:

- **Before generating the content** → fetch `brand-ai` (capability 3) and use it as context to
  enrich the blog — insert relevant internal links, external links, images, videos, and product
  references from the 品牌空间. **If brand-ai returns 404, do not block**: tell the user 品牌空间
  yields higher-quality blogs (auto-inserts links/images/videos/products), suggest configuring it
  in the Seonib Console, then proceed without enrichment.
- **Target platform unknown** → ask "Which platform would you like to publish to?" Available
  types: `wordpress`, `shopify`, `shopline`, `shoplazza`, `wix`, `api-post`. If several are
  connected, let the user pick one or more.
- **Title or content missing** → ask for the blog title and the Markdown content before calling
  the API. Do not fabricate content.
- `publish-content` is always immediate (no scheduling).
- **Always review before publishing.** Show **every** payload field — platform, title, slug, desc,
  cover, tags, lang, **author**, **SEO 源信息 (`seo.title`/`seo.description`/`seo.keywords`)**,
  contentFormat, and content **length** — marking empty ones as "未设置". **Do not print the full
  `content`**, and do not silently omit `author` or SEO. Ask whether to补充 any fields or publish
  now. If they补充, update and re-confirm; if they say publish, proceed. Do not call the API until
  the user confirms.

### Generate Blog Cover

If no keyword is provided, ask: "What keyword should I use for the blog cover?" Wait for the
answer before calling `gen-cover`. After it returns, **display the cover as a markdown image**
(`![cover](<url>)`), not just the URL — the user should see it. Also keep the URL copyable.

### 品牌空间

If the user asks about 品牌空间 / brand settings, call `brand-ai`. If it returns 404 "Brand ai
not found", tell the user 品牌空间 must be configured in the Seonib Console first.

### Error Recovery

If an API returns an authentication failure, missing/invalid token, or invalid parameters, ask
the user for the required information. Never fabricate values. On `integration.config_incomplete`,
list integrations and ask the user to finish setup.

---

## Working rules for the agent

1. **Don't guess credentials.** `SEO_BASE_URL` defaults to `https://api.seonib.com` (override
   only for local/staging). `SEO_TOKEN` is required — prefer **`seo.sh login`** for first-time
   setup; don't require users to set environment variables. The script reads the token from the
   cache, an env var, or an interactive prompt. If none are available (the script errors with
   "SEO_TOKEN is required"), follow **Interactive User Input → Authentication**. Never echo or
   log the token; never invent one.
2. **Check the envelope.** `code != 0` (or missing `data`) means failure — report `message`.
3. **Before publishing**, list integrations and only pass `state==1` platform types in
   `integrationStr`. Don't publish to a platform the user hasn't connected.
4. **`genImageV2` empty string = failure**, not success.
5. Return concise, parsed results to the user (e.g. the cover URL or the publish outcome), not
   raw JSON dumps unless asked.
6. **Use `publish-content` for agent-generated content.** Never fabricate blog content or pass
   made-up values.
