# skills/

Agent-agnostic skill pack for **seonib**. One canonical skill, wired so that
Codex, Claude Code, Cursor, and GitHub Copilot all discover and follow it.

## Layout

```
skills/
└── seonib/
    ├── SKILL.md              # canonical skill: the 4 capabilities, exact request/response
    └── scripts/
        └── seo.sh            # curl wrapper any agent can run
```

## The four capabilities

| Capability | Endpoint |
|---|---|
| 获取用户集成平台 (list integrations) | `GET /api/v1/integrations` |
| 生成博客封面 (generate blog cover) | `POST /api/v1/genImageV2` |
| 获取我的品牌空间 | `GET /api/v1/brandAi` |
| 发布生成的内容 (publish generated content) | `POST /api/v1/publishContent` |

See `skills/seonib/SKILL.md` for full request/response contracts, gotchas, and examples.

## Usage

```bash
# Get your token: open https://app.seonib.com, log in, → API Token page, copy it.
# One-time: cached to ~/.config/seonib/token (mode 600). SEO_BASE_URL defaults to https://api.seonib.com.
bash skills/seonib/scripts/seo.sh login

bash skills/seonib/scripts/seo.sh integrations
bash skills/seonib/scripts/seo.sh brand-ai
bash skills/seonib/scripts/seo.sh gen-cover  '{"keyword":"sustainable fashion"}'
bash skills/seonib/scripts/seo.sh publish-content '{"integrationStr":"wordpress","blog":{"title":"...","content":"# ..."}}'
```

## Multi-agent wiring

The canonical content lives once in `skills/seonib/SKILL.md`. Each AI agent is pointed at it
through its native discovery file:

| Agent | Discovery file | Notes |
|---|---|---|
| OpenAI Codex | `AGENTS.md` (repo root) | Codex reads `AGENTS.md` automatically. |
| Claude Code | `AGENTS.md` (repo root) | Claude Code honors `AGENTS.md` as project memory. |
| Cursor | `.cursor/rules/seonib.mdc` | Auto-suggested when the request matches its description. |
| GitHub Copilot | `.github/copilot-instructions.md` | Loaded as custom instructions for Copilot Chat. |

Each pointer file is intentionally short — it summarizes the four capabilities inline and
instructs the agent to read `skills/seonib/SKILL.md` for exact request/response details before
calling the API. This keeps a **single source of truth**.

### Adding more agents

Drop a pointer file in whatever location the new agent reads (e.g. `CLAUDE.md`, `.windsurfrules`,
`.aiderule`), with the same pattern: list the 4 capabilities and point at `skills/seonib/SKILL.md`.
