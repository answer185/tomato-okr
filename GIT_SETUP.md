# Git 仓库设置说明

## 当前状态

✅ Git 仓库已初始化
✅ 代码已提交到本地仓库
✅ 远程仓库已配置：https://github.com/answer185/tomato-okr

## 推送到远程仓库

由于需要 GitHub 认证，请选择以下方式之一推送代码：

### 方式一：使用 GitHub CLI（推荐）

如果您已安装 GitHub CLI：

```bash
gh auth login
git push -u origin main
```

### 方式二：使用 Personal Access Token

1. 在 GitHub 上创建 Personal Access Token：
   - 访问：https://github.com/settings/tokens
   - 点击 "Generate new token (classic)"
   - 选择权限：至少勾选 `repo`
   - 生成并复制 token

2. 推送时使用 token 作为密码：
```bash
git push -u origin main
# Username: answer185
# Password: <粘贴您的token>
```

### 方式三：配置 SSH 密钥

1. 生成 SSH 密钥（如果还没有）：
```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

2. 添加 SSH 密钥到 ssh-agent：
```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

3. 将公钥添加到 GitHub：
   - 复制公钥：`cat ~/.ssh/id_ed25519.pub`
   - 访问：https://github.com/settings/keys
   - 点击 "New SSH key"，粘贴公钥

4. 更改远程 URL 为 SSH：
```bash
git remote set-url origin git@github.com:answer185/tomato-okr.git
git push -u origin main
```

### 方式四：使用 GitHub Desktop

如果您使用 GitHub Desktop：
1. 打开 GitHub Desktop
2. 选择 "File" -> "Add Local Repository"
3. 选择项目目录
4. 点击 "Publish repository"

## 验证推送

推送成功后，访问 https://github.com/answer185/tomato-okr 查看代码。

## 当前提交信息

```
Initial commit: Tomato OKR project setup

- Laravel API backend with Docker Sail (PostgreSQL + Redis)
- Next.js Web frontend with TypeScript and Tailwind CSS
- Expo mobile app with TypeScript
- Project documentation and configuration files
```

## 注意事项

- `.env` 文件已被 `.gitignore` 排除，不会被提交
- `node_modules/` 和 `vendor/` 目录已被排除
- 敏感信息不会提交到仓库

