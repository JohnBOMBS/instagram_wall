# Instagram API 配置指南 (INSTAGRAM_SETUP.md)

本指南将帮助您从零开始配置 Instagram 官方 API，以便您的 "Instagram Wall" 项目可以拉取真实的实时数据。

## 📋 前置条件

在开始之前，您需要准备：
1.  **Facebook 个人账号** (用于登录开发者后台)
2.  **Instagram 账号** (必须是**商业账号**或**创作者账号**，不能是个人私密号)
3.  **Facebook 公共主页 (Page)** (用于关联 Instagram)

---

## 🚀 第一步：准备 Meta 开发者应用

1.  访问 [Meta for Developers](https://developers.facebook.com/) 并登录。
2.  点击右上角的 **"My Apps" (我的应用)** -> **"Create App" (创建应用)**。
3.  选择 **"Other" (其他)** -> **Next**。
4.  选择 **"Business" (商家)** -> **Next**。
5.  填写应用名称（例如 `InstaWall_Dev`），点击 **Create App**。

---

## 🔗 第二步：添加 Instagram Graph API

1.  在应用仪表盘页面，向下滚动找到 **"Instagram Graph API"**。
2.  点击 **"Set Up" (设置)**。
3.  在左侧菜单，点击 **"Tools" (工具)** -> **"Graph API Explorer" (图谱 API 探索工具)**。

---

## 🔑 第三步：获取访问令牌 (Access Token)

在 Graph API Explorer 页面：

1.  **Meta App**: 选择您刚才创建的应用。
2.  **User or Page**: 选择 "User Token"。
3.  **Permissions (权限)**: 添加以下关键权限（非常重要，少选会导致无法读取）：
    *   `instagram_basic`
    *   `instagram_manage_insights`
    *   `pages_show_list`
    *   `pages_read_engagement`
    *   `public_profile`
4.  点击 **"Generate Access Token" (生成访问口令)**。
5.  此时会弹出一个登录窗口，**务必勾选**您要使用的 Instagram 商业账号和关联的 Facebook 公共主页。

> **注意**：这里生成的是**短期令牌** (有效期 1 小时)。在生产环境中，您通常需要将其交换为长期令牌 (有效期 60 天)，但对于测试来说，短期令牌足够了。

---

## 🆔 第四步：获取 Instagram Business ID

继续在 Graph API Explorer 中操作：

1.  在查询框输入：`GET /me/accounts`
2.  点击 **Submit**。
3.  在返回的 JSON 数据中，找到您 Facebook 主页的 `id`。
4.  复制这个 ID，然后查询：`GET /{YOUR_PAGE_ID}?fields=instagram_business_account`
5.  返回结果中的 `instagram_business_account.id` 就是我们需要填入配置的 **Business ID**。

---

## ⚙️ 第五步：在项目中配置

1.  在项目根目录 (`d:/Antigravity-item/Ruby on Rails/instagram_wall/`) 创建一个名为 `.env` 的文件。
2.  复制以下内容并填入您的真实数据：

```bash
# .env 文件

# 开启真实API模式 (设置为 true 即可开启，删除或设为 false 则使用 Mock 数据)
USE_REAL_INSTAGRAM_API=true

# 您的 Instagram 商业账号 ID (第四步获取的 ID)
INSTAGRAM_BUSINESS_ID=178414xxxxxxx

# 您的访问令牌 (第三步生成的 Access Token)
INSTAGRAM_ACCESS_TOKEN=EAABxxxxxxxxx
```

---

## ✅ 第六步：重启与验证

1.  重启 Rails 服务器：
    ```bash
    Ctrl+C 停止服务器
    rails s
    ```
2.  在浏览器访问 `http://localhost:3000`。
3.  输入一个话题（例如 `nature` 或 `architecture`）。
4.  如果在 `.env` 中配置正确，系统现在就会尝试去 Instagram 真实服务器拉取数据了！

---

## ❓ 常见问题

**Q: 为什么获取不到数据？**
A: 请检查：
1.  您的 Instagram 账号是否已转为**商业账号**？
2.  Token 是否已过期？
3.  在生成 Token 时，是否勾选了所有必要的权限？


---

## ⏳ 第七步：获取长期令牌 (推荐)

默认生成的 Token 有效期只有 1 小时。为了避免频繁更换，您可以换取一个 **60天有效** 的长期令牌。

### 1. 准备信息
*   回到 [Meta 开发者后台](https://developers.facebook.com/apps/)。
*   点击左侧菜单 **"App settings" (应用设置)** -> **"Basic" (基本)**。
*   复制 **App ID**。
*   点击 **App Secret** 旁边的 "Show" 按钮（可能需要输入密码），然后复制 **App Secret**。

### 2. 交换令牌
在浏览器的地址栏中，构造并访问以下 URL（请替换大括号 `{}` 里的内容）：

```
https://graph.facebook.com/v18.0/oauth/access_token?grant_type=fb_exchange_token&client_id={您的App_ID}&client_secret={您的App_Secret}&fb_exchange_token={您现有的短期Token}
```

> **注意**：替换时请**去掉**大括号 `{}`，只要填入 ID 和 Secret 的数字/字符串即可。


### 3. 获取结果
访问后，浏览器会返回一段 JSON。里面的 `access_token` 就是长期令牌！
请把这个新的长 Token 更新到您的 `.env` 文件中。

