# 🚀 Seonib Skill

> 让 **Claude Code**、**OpenAI Codex**、**Cursor** 和 **GitHub Copilot** 成为你的 AI SEO 内容专家。

Seonib Skill 将 AI 编程助手与你的 **Seonib** 工作空间连接，让 AI 在生成内容之前，自动了解你的商品、品牌信息和发布平台。

不再生成千篇一律的 AI 文章，而是生成真正适合 Google 和 AI Search（AEO）的高质量内容，并可一键发布到你的网站。

---

# ✨ 你可以做什么？

安装 Seonib Skill 后，你只需要对 AI 说：

> 为这个商品生成一篇 SEO 博客。

或者：

> 为这个商品写一篇购买指南（Buying Guide）。

或者：

> 为我的 Shopify 商店生成一篇 AI Search 优化文章。

剩下的交给 AI。

它会自动完成：

- 🛍 读取商品信息
- 🎯 理解品牌风格（Brand Voice）
- 🔗 自动插入内链和外链
- 🖼 自动生成博客封面
- ✍️ 生成 SEO & AEO 优化文章
- 🚀 发布到已连接的平台

无需复杂 Prompt。

无需复制粘贴。

---

# 📦 安装教程

安装 Seonib Skill 只需几分钟。

---

## 第一步：下载 Seonib Skill

克隆仓库：

```bash
git clone https://github.com/seonib/seonib-skill.git
```

或者直接下载最新 ZIP 压缩包。

---

## 第二步：安装到你的 AI 助手

Seonib Skill 当前支持以下 AI 编程助手：

- ✅ Claude Code
- ✅ OpenAI Codex
- ✅ Cursor
- ✅ GitHub Copilot

请选择以下任意一种安装方式。

---

### 🚀 方式一：命令行安装（推荐）

这是最简单、最快捷的安装方式。

首先克隆仓库：

```bash
git clone https://github.com/seonib/seonib-skill.git
```

进入项目目录：

```bash
cd seonib-skill
```

接下来，根据你使用的 AI 助手完成安装。

---

#### Claude Code

将 Seonib Skill 复制到 Claude Code 的 Skills 目录：

```bash
mkdir -p ~/.claude/skills
cp -R skills/seonib ~/.claude/skills/
```

复制完成后，**重新启动 Claude Code**。

启动后，Claude Code 会自动识别并加载 Seonib Skill。

---

#### OpenAI Codex

直接使用 Codex 打开刚刚克隆的 `seonib-skill` 项目即可。

Codex 会自动读取仓库中的 `AGENTS.md` 文件，并加载 Seonib Skill。

无需额外配置。

如果 Codex 已经打开，请重新启动一次。

---

#### Cursor

使用 Cursor 打开 `seonib-skill` 项目。

Cursor 会自动读取项目中的：

```
.cursor/rules/
```

重新启动 Cursor 后即可生效。

---

#### GitHub Copilot

使用 Visual Studio Code 打开 `seonib-skill` 项目。

GitHub Copilot 会自动加载：

```
.github/copilot-instructions.md
```

如果 VS Code 已经打开，请重新启动一次。

---

### 📁 方式二：手动安装

如果你下载的是 ZIP 压缩包，而不是通过 Git 克隆，可以按照以下步骤安装。

#### 1. 解压下载的 ZIP 文件

解压后，你会看到如下目录结构：

```
seonib-skill
└── skills
    └── seonib
```

---

#### 2. 复制 Skill

复制整个 **`seonib`** 文件夹。

---

#### 3. 粘贴到 AI 助手的 Skills 目录

例如 Claude Code：

```
~/.claude/skills/
```

最终目录结构应如下：

```
~/.claude/
└── skills
    └── seonib
        ├── SKILL.md
        └── scripts
```

---

#### 4. 重启 AI 助手

重新启动 Claude Code、Cursor、Codex 或 GitHub Copilot。

启动后，Seonib Skill 会自动加载。

---

## ✅ 验证是否安装成功

打开你的 AI 助手，并输入：

```text
Seonib Skill 可以做什么？
```

或者直接输入：

```text
请为这个 Shopify 商品生成一篇 SEO 博客。

https://yourstore.com/products/example
```

如果 AI 能够识别 Seonib Skill，并开始读取商品信息、品牌信息或执行 SEO 内容生成流程，说明安装已经成功。

🎉 现在，你已经可以开始使用 Seonib Skill 自动生成和发布 SEO/AEO 内容了。

---

## 第三步：连接 Seonib

登录 Seonib 控制台：

👉 https://app.seonib.com

进入 **API Token** 页面，复制你的 Token。

然后执行：

```bash
bash skills/seonib/scripts/seo.sh login
```

按照提示粘贴 Token。

至此安装完成。

---

# 🎉 开始使用

现在打开 Claude Code、Codex、Cursor 或 GitHub Copilot，直接输入你的需求即可。

例如：

---

## 生成 SEO 博客

```
帮我为这个 Shopify 商品生成一篇 SEO 博客。

https://yourstore.com/products/leather-wallet
```

---

## 生成商品评测

```
为这个商品生成一篇评测文章。

https://yourstore.com/products/espresso-machine
```

---

## 生成购买指南

```
为这个商品生成一篇 Buying Guide。

https://yourstore.com/products/standing-desk
```

---

## 生成对比文章

```
对比 Dyson V15 与 Shark Detect Pro。

包含优缺点和购买建议。
```

---

## 自动发布

```
生成一篇 SEO 文章，并发布到我的 WordPress 网站。
```

AI 会自动完成发布。

---

# 🤖 Seonib 与普通 AI 有什么不同？

普通 AI 只能写文章。

Seonib 会先理解你的业务，再生成内容。

| 普通 AI | Seonib Skill |
|----------|--------------|
| 生成通用内容 | 生成 SEO & AEO 优化内容 |
| 不知道你的商品 | 自动读取商品信息 |
| 不知道你的品牌 | 自动理解品牌上下文 |
| 不会插入内链 | 自动插入品牌内链 |
| 不会引用外链 | 自动引用品牌配置资源 |
| 没有博客封面 | 自动生成封面图 |
| 无法发布 | 自动发布到网站 |

---

# ⚡ 工作流程

每次你让 AI 创建内容时，Seonib 都会自动执行以下流程：

```
输入商品链接
        │
        ▼
分析商品信息
        │
        ▼
读取品牌上下文
        │
        ▼
生成 SEO / AEO 内容
        │
        ▼
生成博客封面
        │
        ▼
发布到网站
```

整个过程全部自动完成。

---

# 🌍 支持的平台

Seonib 可以直接发布到你已经连接的平台，例如：

- Shopify
- WordPress
- WooCommerce
- 自定义 CMS
- 更多平台持续增加中

---

# 💡 适合谁使用？

Seonib Skill 非常适合：

- Shopify 商家
- WooCommerce 商家
- 独立站卖家
- 跨境电商运营
- SEO 团队
- 内容营销团队
- AI Search（AEO）优化
- 商品测评网站
- Affiliate 网站

---

# ❤️ 为什么电商商家喜欢 Seonib？

过去，你需要花几个小时：

- 写 Prompt
- 调整 AI 输出
- 查找商品信息
- 插入图片
- 添加内链
- 手动发布

现在，你只需要告诉 AI：

```
为我的 Summer Collection 生成 SEO 文章。
```

或者：

```
为我的咖啡店生成 10 篇 AI Search 优化博客。
```

或者：

```
每周生成一篇游戏键盘购买指南，并发布到网站。
```

剩下的工作全部交给 Seonib。

---

# 🔐 安全可靠

你的 API Token 仅保存在本地设备。

Seonib Skill 只会访问你自己的 Seonib 工作空间，不会与其他用户共享任何数据。

---

# 📚 了解更多

官方网站

https://seonib.com

控制台

https://app.seonib.com

帮助中心

https://seonib.com/help

---

# ⭐ 支持 Seonib Skill

如果 Seonib Skill 为你节省了时间，欢迎给本项目点一个 **⭐ Star**。

你的支持能够帮助更多电商商家体验 AI 驱动的 SEO 与 AI Search 内容创作。

祝你获得更多自然流量！🚀
