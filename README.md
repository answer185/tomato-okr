# 🍅 Tomato OKR

番茄工作法 + OKR目标管理应用

## 项目简介

Tomato OKR是一个结合了番茄工作法（Pomodoro Technique）和OKR（Objectives and Key Results）目标管理方法的全栈应用。帮助用户通过时间管理和目标设定，提高工作效率和达成目标。

## 项目结构

```
tomato-okr/
├── api/          # Laravel API后端
├── web/          # Next.js Web前端
├── mobile/       # Expo移动端应用
└── README.md     # 项目说明文档
```

## 技术栈

### 后端 (API)
- **框架**: Laravel 11
- **PHP版本**: 8.4
- **数据库**: PostgreSQL 16
- **缓存/队列**: Redis 7
- **容器化**: Docker + Laravel Sail

### Web前端
- **框架**: Next.js 15
- **语言**: TypeScript
- **样式**: Tailwind CSS
- **React版本**: 19

### 移动端
- **框架**: Expo SDK
- **语言**: TypeScript
- **React Native**: 最新版本

## 环境要求

### 必需
- **Node.js**: >= 18.17 (当前: v22.17.1)
- **Docker Desktop**: 最新版本
- **npm**: 随Node.js安装

### 可选
- **nvm**: Node版本管理（已安装）
- **Xcode**: iOS开发（macOS）
- **Android Studio**: Android开发

## 快速开始

> 💡 **提示**: 查看 [QUICKSTART.md](./QUICKSTART.md) 获取详细的快速启动指南

### 一键启动（推荐）

```bash
# macOS/Linux
./start.sh

# 或手动启动（见下方）
```

### 2. 启动后端API

```bash
cd api

# 安装依赖（使用Docker）
docker run --rm \
    -u "$(id -u):$(id -g)" \
    -v "$(pwd):/var/www/html" \
    -w /var/www/html \
    laravelsail/php84-composer:latest \
    composer install --ignore-platform-reqs

# 配置环境变量
cp .env.example .env

# 生成应用密钥
docker run --rm \
    -u "$(id -u):$(id -g)" \
    -v "$(pwd):/var/www/html" \
    -w /var/www/html \
    laravelsail/php84-composer:latest \
    php artisan key:generate

# 启动Docker服务
docker-compose up -d

# 运行数据库迁移
docker-compose exec laravel.test php artisan migrate
```

API服务将在 http://localhost:8080 启动

### 3. 启动Web前端

```bash
cd web

# 安装依赖
npm install

# 配置环境变量
echo "NEXT_PUBLIC_API_URL=http://localhost:8080/api" > .env.local

# 启动开发服务器
npm run dev
```

Web应用将在 http://localhost:3000 启动

### 4. 启动移动端

```bash
cd mobile

# 安装依赖
npm install

# 配置环境变量
echo "EXPO_PUBLIC_API_URL=http://localhost:8080/api" > .env

# 启动开发服务器
npm start
```

使用Expo Go扫描二维码在手机上预览

## 服务端口

| 服务 | 端口 | 说明 |
|------|------|------|
| API后端 | 8080 | Laravel API服务 |
| Web前端 | 3000 | Next.js开发服务器 |
| PostgreSQL | 5432 | 数据库 |
| Redis | 6379 | 缓存和队列 |

> 注意：如果端口冲突，可以在各项目的配置文件中修改端口

## 开发指南

### API开发

详细文档请参考 [api/README.md](./api/README.md)

```bash
cd api
./vendor/bin/sail artisan make:controller Api/UserController
./vendor/bin/sail artisan make:model User -m
```

### Web开发

详细文档请参考 [web/README.md](./web/README.md)

```bash
cd web
npm run dev
```

### 移动端开发

详细文档请参考 [mobile/README.md](./mobile/README.md)

```bash
cd mobile
npm start
```

## 数据库配置

### PostgreSQL连接信息

- **主机**: localhost
- **端口**: 5432
- **数据库**: tomato_okr
- **用户名**: sail
- **密码**: password

### Redis连接信息

- **主机**: localhost
- **端口**: 6379
- **密码**: (无)

> 这些配置可以在 `api/.env` 文件中修改

## 常用命令

### 后端

```bash
cd api

# 启动服务
docker-compose up -d

# 停止服务
docker-compose down

# 查看日志
docker-compose logs -f laravel.test

# 执行Artisan命令
docker-compose exec laravel.test php artisan migrate
```

### Web前端

```bash
cd web

# 开发模式
npm run dev

# 构建生产版本
npm run build

# 启动生产服务器
npm start
```

### 移动端

```bash
cd mobile

# 启动开发服务器
npm start

# iOS开发
npm run ios

# Android开发
npm run android
```

## 项目配置

### 环境变量

各项目需要配置的环境变量：

**API (api/.env)**
```env
APP_PORT=8080
DB_DATABASE=tomato_okr
DB_USERNAME=sail
DB_PASSWORD=password
FORWARD_DB_PORT=5432
FORWARD_REDIS_PORT=6379
```

**Web (web/.env.local)**
```env
NEXT_PUBLIC_API_URL=http://localhost:8080/api
```

**Mobile (mobile/.env)**
```env
EXPO_PUBLIC_API_URL=http://localhost:8080/api
```

## 故障排除

### Docker相关问题

1. **端口被占用**
   - 修改 `api/.env` 中的端口配置
   - 或停止占用端口的其他服务

2. **Docker镜像下载失败**
   - 检查网络连接
   - 尝试使用国内镜像源

3. **权限问题**
   ```bash
   sudo chown -R $USER:$USER .
   ```

### Node.js版本问题

如果Node.js版本不匹配，使用nvm切换：

```bash
# 查看可用版本
nvm list-remote

# 安装指定版本
nvm install 18.17.0

# 使用指定版本
nvm use 18.17.0
```

### 依赖安装问题

```bash
# 清理缓存
npm cache clean --force

# 删除node_modules重新安装
rm -rf node_modules package-lock.json
npm install
```

## 开发计划

- [ ] 用户认证系统
- [ ] 番茄钟功能
- [ ] OKR目标管理
- [ ] 数据统计和分析
- [ ] 多设备同步

## 贡献指南

1. Fork项目
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启Pull Request

## 许可证

MIT License

## 联系方式

如有问题或建议，请提交Issue或联系项目维护者。

