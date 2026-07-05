# 🚀 Seonib Skill

<p align="center">

English | <a href="./README-ZH_CN.md">简体中文</a>

</p>

> Turn **Claude Code**, **OpenAI Codex**, **Cursor**, and **GitHub Copilot** into an AI SEO expert for your ecommerce store.

Seonib Skill connects your AI coding assistant with your **Seonib** workspace, allowing it to understand your products, brand, and publishing platforms before generating content.

Instead of writing generic articles, your AI can create SEO and AI Search (AEO) content that's tailored to your business—and even publish it automatically.

---

## ✨ What You Can Do

With Seonib Skill installed, simply ask your AI:

> Generate an SEO blog for this product.

or

> Write a buying guide for ergonomic office chairs.

or

> Publish an AI Search optimized article for my Shopify store.

That's it.

The AI will automatically:

- 🛍 Read your product information
- 🎯 Understand your brand voice
- 🔗 Insert internal & external links
- 🖼 Generate a featured image
- ✍️ Write SEO & AEO optimized content
- 🚀 Publish directly to your connected platform

No prompt engineering.

No manual copy & paste.

---

# 📦 Installation

Installing Seonib Skill only takes a few minutes.

---

## Step 1 — Download Seonib Skill

Clone this repository:

```bash
git clone https://github.com/seonib/seonib-skill.git
```

Or download the latest ZIP from GitHub Releases.

---

## Step 2 — Install into Your AI Agent

Seonib Skill works with:

- ✅ Claude Code
- ✅ OpenAI Codex
- ✅ Cursor
- ✅ GitHub Copilot

Choose one of the installation methods below.

---

### 🚀 Option 1 — Install via Command Line (Recommended)

The easiest way to install Seonib Skill is using Git.

Clone the repository:

```bash
git clone https://github.com/seonib/seonib-skill.git
```

Enter the project directory:

```bash
cd seonib-skill
```

The repository already contains everything your AI assistant needs.

Depending on the AI assistant you use:

#### Claude Code

Copy the skill into Claude Code's Skills directory:

```bash
mkdir -p ~/.claude/skills
cp -R skills/seonib ~/.claude/skills/
```

Restart Claude Code.

---

#### OpenAI Codex

Open the cloned project directly in Codex.

Codex will automatically load the included `AGENTS.md` file.

No additional setup is required.

---

#### Cursor

Open the cloned project in Cursor.

Cursor will automatically detect the rules inside:

```
.cursor/rules/
```

Restart Cursor if it was already running.

---

#### GitHub Copilot

Open the project in Visual Studio Code.

GitHub Copilot automatically loads the instructions from:

```
.github/copilot-instructions.md
```

Restart VS Code if necessary.

---

### 📁 Option 2 — Manual Installation

If you downloaded the ZIP package instead of using Git:

1. Extract the downloaded ZIP file.

2. Open the extracted folder.

```
seonib-skill
└── skills
    └── seonib
```

3. Copy the entire **seonib** folder.

4. Paste it into your AI assistant's Skills directory.

For Claude Code:

```
~/.claude/skills/
```

The final folder structure should look like:

```
~/.claude/
└── skills
    └── seonib
        ├── SKILL.md
        └── scripts
```

5. Restart your AI assistant.

Seonib Skill will be detected automatically.

---

### ✅ Verify the Installation

Open your AI assistant and ask:

```
What can Seonib Skill do?
```

or

```
Generate an SEO blog for this Shopify product.

https://yourstore.com/products/example
```

If your AI understands your request and starts using Seonib Skill, the installation was successful.

---

## Step 3 — Connect Your Seonib Account

Log in to your Seonib account:

👉 https://app.seonib.com

Open **API Token** and copy your personal token.

Then run:

```bash
bash skills/seonib/scripts/seo.sh login
```

Paste your token when prompted.

You're ready to go.

---

# 🎉 You're Done!

Now open Claude Code, Codex, Cursor, or GitHub Copilot and start asking naturally.

For example:

---

## Generate an SEO Blog

```
Generate an SEO blog for this Shopify product.

https://yourstore.com/products/leather-wallet
```

---

## Generate a Product Review

```
Write a review article for

https://yourstore.com/products/espresso-machine
```

---

## Generate a Buying Guide

```
Write a buying guide about standing desks.
```

---

## Generate a Comparison Article

```
Compare Dyson V15 and Shark Detect Pro.

Include pros, cons and buying advice.
```

---

## Publish Directly

```
Generate an SEO article for this product and publish it to WordPress.
```

The AI will automatically publish the article to your connected platform.

---

# 🤖 What Makes Seonib Different?

Traditional AI only writes.

Seonib understands your business first.

| Traditional AI | Seonib Skill |
|----------------|--------------|
| Writes generic articles | Generates SEO & AEO content |
| Doesn't know your products | Reads your product information |
| Doesn't know your brand | Uses your brand context |
| No internal links | Automatically inserts internal links |
| No external links | Uses your configured resources |
| No featured image | Generates blog cover automatically |
| Manual publishing | One-click publishing |

---

# ⚡ How It Works

Every time you ask your AI to create content, Seonib automatically performs the following workflow:

```
Your Request
        │
        ▼
Understand Your Brand
        │
        ▼
Read Product Information
        │
        ▼
Generate SEO / AEO Content
        │
        ▼
Generate Blog Cover
        │
        ▼
Publish to Your Website
```

Everything happens automatically behind the scenes.

---

# 🌍 Supported Platforms

You can publish directly to platforms connected with your Seonib workspace.

Examples include:

- Shopify
- WordPress
- WooCommerce
- Custom CMS
- More coming soon

---

# 💡 Typical Use Cases

Seonib Skill is perfect for:

- Shopify store owners
- WooCommerce stores
- Ecommerce marketers
- SEO agencies
- Content marketers
- AI Search (AEO) optimization
- Affiliate websites
- Product review websites

---

# ❤️ Why Ecommerce Merchants Love It

Instead of spending hours writing prompts and editing articles, simply tell your AI what you want.

Example:

```
Generate an SEO article for all products in my Summer Collection.
```

or

```
Write ten AI Search optimized blogs for my coffee store.
```

or

```
Publish a weekly buying guide for gaming keyboards.
```

Your AI does the work.

---

# 🔐 Secure

Your API Token is stored locally on your computer.

Seonib Skill only accesses your own Seonib workspace and never shares your data with other users.

---

# 📚 Learn More

Website

[https://seonib.com](https://seonib.com/)

Dashboard

[https://app.seonib.com](https://app.seonib.com/)

Documentation

[https://seonib.com/](https://seonib.com/help)

---

# ⭐ Support the Project

If Seonib Skill saves you time, please consider giving this repository a ⭐ on GitHub.

It helps more ecommerce merchants discover AI-powered SEO.

Happy ranking! 🚀
