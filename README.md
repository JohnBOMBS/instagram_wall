# 📸 Instagram Wall

一个实时的 Instagram 照片墙应用，基于 Ruby on Rails 和 Instagram Graph API 构建，支持实时订阅和展示指定话题的 Instagram 帖子。

## ✨ 功能特性

- 🔄 **实时更新** - 使用 Turbo Streams 和 ActionCable 实现无刷新实时推送
- 🎨 **瀑布流布局** - 响应式设计，自适应多种屏幕尺寸
- 📱 **Instagram API 集成** - 支持官方 Instagram Graph API 
- 🐳 **Docker 支持** - 一键启动,环境隔离
- 👤 **用户信息展示** - 显示发帖用户的头像和用户名
- 🏷️ **多话题支持** - 可同时监听多个不同的话题标签

## 🛠️ 技术栈

- **后端**: Ruby on Rails 7.2.0
- **前端**: HTML, CSS (Tailwind CSS), JavaScript (Turbo Streams)
- **API**: Instagram Graph API
- **数据库**: SQLite3
- **容器化**: Docker & Docker Compose
- **实时通信**: ActionCable (WebSocket)

## 📋 系统要求

- Docker & Docker Compose
- Instagram Business 账号
- Meta Developer App
- Facebook 主页（关联 Instagram Business 账号）

## 🚀 快速开始

### 1. 克隆仓库

```bash
git clone https://github.com/JhonBOMB/instagram_wall.git
cd instagram_wall
```

### 2. 配置环境变量

创建 `.env` 文件：

```bash
# Instagram API 配置
USE_REAL_INSTAGRAM_API=true
INSTAGRAM_ACCESS_TOKEN=your_long_lived_access_token
INSTAGRAM_BUSINESS_ID=your_instagram_business_account_id
```

> ⚠️ **重要**: 请参考 [INSTAGRAM_SETUP.md](INSTAGRAM_SETUP.md) 获取详细的 API 配置步骤

### 3. 启动应用

```bash
docker-compose up
```

应用将在 `http://localhost:3001` 启动

### 4. 创建话题并开始监听

1. 访问 `http://localhost:3001`
2. 创建一个新话题（例如：猫、旅行、美食）
3. 在 Instagram 上发布带有该话题标签的照片
4. 等待 5-10 秒，照片将自动出现在墙上！

## 📖 详细文档

- [Instagram API 配置指南](INSTAGRAM_SETUP.md) - 如何获取 Access Token 和配置权限
- [项目架构说明](PROJECT_README.md) - 代码结构和工作原理

## 🎯 核心工作流程

1. **后台任务** (`TopicUpdateJob`) 每 5 秒轮询 Instagram API
2. **数据抓取** (`OfficialInstagramFetcher`) 获取用户的媒体数据并筛选
3. **实时广播** (`Post` model) 使用 Turbo Streams 推送新帖子到所有在线用户
4. **前端展示** 瀑布流布局自动显示新内容

## 🔧 开发模式 vs 正式模式

### 开发模式（当前）
- ✅ 只能获取你自己账号的帖子
- ✅ 适合测试和演示
- ⚠️ 公开标签搜索受限

### 正式模式（需要 Meta 审核）
- 需要通过 Meta App Review
- 需要完成企业认证
- 可以搜索公开标签，获取所有用户的帖子

## 🌐 端口配置

默认端口：`3001`

如需修改，编辑 `docker-compose.yml`：

```yaml
ports:
  - "your_port:3000"
```

## 📝 许可证

MIT License

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 💡 灵感来源

本项目旨在展示如何将社交媒体内容实时集成到 Web 应用中，适用于活动展示、品牌营销、内容聚合等场景。

---

**由 Antigravity AI 协助开发** 🚀
