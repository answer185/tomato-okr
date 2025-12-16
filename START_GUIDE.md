# 启动指南

## 回答您的问题

### 1. Docker是否已经安装好了？

✅ **是的，Docker已经安装并运行**

- Docker版本：28.3.2
- Docker Desktop正在运行
- 当前有其他项目的容器在运行（cjerp-api相关）

### 2. 这3个项目是否使用start.sh一次性启动？

**部分是的**，但需要注意：

- ✅ **API服务**：通过 `start.sh` 自动启动（Docker容器）
- ✅ **Web服务**：通过 `start.sh` 自动启动（后台运行）
- ⚠️ **移动端服务**：需要**单独手动启动**（交互式，显示二维码）

## 启动方式

### 方式一：使用start.sh脚本（推荐）

```bash
./start.sh
```

这个脚本会：
1. ✅ 检查Docker和Node.js环境
2. ✅ 自动安装API的Composer依赖（如果需要）
3. ✅ 配置API环境变量并启动Docker容器
4. ✅ 运行数据库迁移
5. ✅ 安装Web的npm依赖（如果需要）
6. ✅ 启动Web开发服务器（后台运行）
7. ⚠️ 配置移动端环境，但**不会启动**（需要手动启动）

**移动端需要单独启动**：
```bash
cd mobile
npm start
```

### 方式二：手动分步启动

如果遇到问题，可以分步启动：

#### 1. 启动API服务

```bash
cd api

# 首次启动：安装依赖
docker run --rm \
    -u "$(id -u):$(id -g)" \
    -v "$(pwd):/var/www/html" \
    -w /var/www/html \
    laravelsail/php84-composer:latest \
    composer install --ignore-platform-reqs

# 配置环境变量
cp env.example .env  # 如果存在
# 或手动创建.env文件

# 启动Docker服务
docker-compose up -d

# 生成应用密钥（首次）
docker-compose exec laravel.test php artisan key:generate

# 运行数据库迁移
docker-compose exec laravel.test php artisan migrate
```

#### 2. 启动Web服务

```bash
cd web

# 安装依赖（首次）
npm install

# 配置环境变量
echo "NEXT_PUBLIC_API_URL=http://localhost:8080/api" > .env.local

# 启动开发服务器
npm run dev
```

#### 3. 启动移动端服务

```bash
cd mobile

# 安装依赖（首次）
npm install

# 配置环境变量
echo "EXPO_PUBLIC_API_URL=http://localhost:8080/api" > .env

# 启动Expo开发服务器
npm start
```

## 端口说明

| 服务 | 端口 | 说明 |
|------|------|------|
| API | 8080 | Laravel API服务 |
| Web | 3000 | Next.js开发服务器 |
| PostgreSQL | 5432 | 数据库（Docker内部） |
| Redis | 6379 | 缓存（Docker内部） |

⚠️ **注意**：如果端口被占用，可以修改配置文件：

- **API端口**：修改 `api/.env` 中的 `APP_PORT`
- **Web端口**：修改 `web/package.json` 中的 `dev` 脚本，添加 `-p 3001`

## 验证服务状态

### 检查API服务

```bash
# 检查Docker容器状态
cd api
docker-compose ps

# 测试API健康检查
curl http://localhost:8080/api/health
```

### 检查Web服务

打开浏览器访问：http://localhost:3000

### 检查移动端服务

运行 `npm start` 后，终端会显示：
- 二维码（用于Expo Go扫描）
- 开发服务器地址
- 快捷键说明

## 停止服务

### 停止所有服务

```bash
# 停止API（Docker容器）
cd api
docker-compose down

# 停止Web（如果后台运行）
pkill -f "next dev"

# 停止移动端（在运行npm start的终端按Ctrl+C）
```

### 一键停止脚本

创建 `stop.sh`：

```bash
#!/bin/bash
cd api && docker-compose down && cd ..
pkill -f "next dev" || true
pkill -f "expo start" || true
echo "✅ 所有服务已停止"
```

## 常见问题

### Q1: 端口8080被占用怎么办？

**解决方案**：
1. 修改 `api/.env` 文件：
   ```env
   APP_PORT=8081
   ```
2. 更新 `web/.env.local`：
   ```env
   NEXT_PUBLIC_API_URL=http://localhost:8081/api
   ```
3. 更新 `mobile/.env`：
   ```env
   EXPO_PUBLIC_API_URL=http://localhost:8081/api
   ```
4. 重启API服务：
   ```bash
   cd api
   docker-compose down
   docker-compose up -d
   ```

### Q2: Docker容器启动失败？

**检查步骤**：
```bash
# 1. 检查Docker是否运行
docker ps

# 2. 查看容器日志
cd api
docker-compose logs

# 3. 检查端口占用
lsof -i :8080 -i :5432 -i :6379

# 4. 清理并重新启动
docker-compose down -v
docker-compose up -d
```

### Q3: 为什么移动端不能后台启动？

Expo开发服务器需要：
- 显示二维码供手机扫描
- 提供交互式开发菜单
- 实时显示日志和错误信息

因此需要在单独的终端窗口中运行，不适合后台启动。

### Q4: 如何同时启动所有服务？

**推荐方式**：使用终端标签页或终端分屏

1. **终端1**：运行 `./start.sh`（启动API和Web）
2. **终端2**：运行 `cd mobile && npm start`（启动移动端）

或者使用tmux/screen：
```bash
# 安装tmux（如果没有）
brew install tmux

# 创建新会话
tmux new-session -d -s tomato-okr

# 在tmux中启动服务
tmux send-keys './start.sh' C-m
tmux split-window -h
tmux send-keys 'cd mobile && npm start' C-m
tmux attach -t tomato-okr
```

## 开发工作流建议

1. **首次启动**：
   ```bash
   ./start.sh
   # 然后在另一个终端
   cd mobile && npm start
   ```

2. **日常开发**：
   - API：`cd api && docker-compose up -d`（如果已停止）
   - Web：`cd web && npm run dev`（如果已停止）
   - Mobile：`cd mobile && npm start`（如果已停止）

3. **查看日志**：
   - API：`cd api && docker-compose logs -f laravel.test`
   - Web：在运行 `npm run dev` 的终端查看
   - Mobile：在运行 `npm start` 的终端查看

## 下一步

- 📖 查看 [README.md](./README.md) 了解项目详情
- 📚 查看 [DEVELOPMENT.md](./DEVELOPMENT.md) 获取开发指南
- 🚀 开始开发您的功能！

