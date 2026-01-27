# Instagram Real-time Topic Wall

一个基于 Ruby on Rails 7 + Hotwire + Tailwind CSS构建的实时 Instagram 话题墙应用。
支持双模式：**演示模式 (Mock)** 和 **真实 API 模式**。

## 🌟 功能特性

*   **实时更新**：无需刷新页面，新帖子会自动推送到所有连接的客户端（使用 Turbo Streams + WebSocket）。
*   **漂亮 UI**：使用 Tailwind CSS 打造的高级暗黑玻璃拟态风格。
*   **双模式切换**：
    *   **Mock 模式**：内置高清演示图（自然、科技、猫咪、美食），适合无 Key 演示。
    *   **API 模式**：对接 Instagram Graph API，拉取真实话题数据。
*   **响应式布局**：完美适配桌面和移动端浏览器。

## 🚀 快速开始

### 1. 安装依赖

```bash
bundle install
```

### 2. 配置数据库

```bash
rails db:migrate
```

### 3. 启动服务器

```bash
rails s
```
访问：`http://localhost:3000`

## ⚙️ API 配置

本项目支持使用官方 Instagram Graph API。

1.  请阅读根目录下的 `INSTAGRAM_SETUP.md` 指南，获取 Token 和 ID。
2.  在 `.env` 文件中配置：

```bash
USE_REAL_INSTAGRAM_API=true
INSTAGRAM_BUSINESS_ID=your_id
INSTAGRAM_ACCESS_TOKEN=your_token
```

## 🛠️ 技术栈

*   **后端**: Ruby on Rails 7.2
*   **前端**: Hotwire (Turbo + Stimulus), Tailwind CSS
*   **数据库**: SQLite3
*   **后台任务**: ActiveJob (Async)

## 📝 演示话题 (Mock 模式)

在未配置 API 时，尝试输入以下话题查看演示效果：
*   `#nature`
*   `#tech`
*   `#cats`
*   `#food`
