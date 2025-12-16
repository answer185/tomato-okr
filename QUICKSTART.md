# 快速启动指南

本指南将帮助您快速启动Tomato OKR项目的所有服务。

## 前置要求检查

在开始之前，请确保：

- ✅ Docker Desktop已安装并运行
- ✅ Node.js >= 18.17已安装
- ✅ 端口8080、3000、5432、6379未被占用

## 一键启动脚本

### macOS/Linux

```bash
# 给脚本添加执行权限
chmod +x start.sh

# 运行启动脚本
./start.sh
```

### Windows

```powershell
# 运行启动脚本
.\start.ps1
```

## 手动启动步骤

### 步骤1: 启动后端API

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
if [ ! -f .env ]; then
    cp env.example .env
    # 生成应用密钥
    docker run --rm \
        -u "$(id -u):$(id -g)" \
        -v "$(pwd):/var/www/html" \
        -w /var/www/html \
        laravelsail/php84-composer:latest \
        php artisan key:generate
fi

# 启动Docker服务
docker-compose up -d

# 等待服务启动（约30秒）
sleep 30

# 运行数据库迁移
docker-compose exec laravel.test php artisan migrate || echo "迁移可能已运行"

echo "✅ API服务已启动: http://localhost:8080"
```

### 步骤2: 启动Web前端

```bash
cd ../web

# 安装依赖（如果未安装）
if [ ! -d node_modules ]; then
    npm install
fi

# 配置环境变量
if [ ! -f .env.local ]; then
    echo "NEXT_PUBLIC_API_URL=http://localhost:8080/api" > .env.local
fi

# 启动开发服务器（后台运行）
npm run dev &
WEB_PID=$!

echo "✅ Web服务已启动: http://localhost:3000 (PID: $WEB_PID)"
```

### 步骤3: 启动移动端

```bash
cd ../mobile

# 安装依赖（如果未安装）
if [ ! -d node_modules ]; then
    npm install
fi

# 配置环境变量
if [ ! -f .env ]; then
    echo "EXPO_PUBLIC_API_URL=http://localhost:8080/api" > .env
fi

# 启动Expo开发服务器
echo "✅ 移动端服务启动中..."
echo "📱 使用Expo Go扫描二维码在手机上预览"
npm start
```

## 验证服务状态

### 检查API服务

```bash
curl http://localhost:8080/api/health
```

预期响应：
```json
{
  "status": "ok",
  "timestamp": "2024-..."
}
```

### 检查Web服务

打开浏览器访问：http://localhost:3000

### 检查移动端服务

运行 `npm start` 后，会显示二维码和开发服务器地址。

## 停止所有服务

### 停止API服务

```bash
cd api
docker-compose down
```

### 停止Web服务

```bash
# 如果在前台运行，按 Ctrl+C
# 如果在后台运行，找到进程并终止
pkill -f "next dev"
```

### 停止移动端服务

```bash
# 按 Ctrl+C 停止Expo开发服务器
```

## 一键停止脚本

```bash
# 停止所有服务
cd api && docker-compose down && cd ..
pkill -f "next dev" || true
pkill -f "expo start" || true
echo "✅ 所有服务已停止"
```

## 常见问题

### 问题1: Docker服务无法启动

**解决方案**:
```bash
# 检查Docker状态
docker ps

# 重启Docker Desktop
# 然后重新运行 docker-compose up -d
```

### 问题2: 端口被占用

**解决方案**:
```bash
# 查看占用端口的进程
lsof -i :8080
lsof -i :3000

# 终止进程或修改配置文件中的端口
```

### 问题3: 数据库连接失败

**解决方案**:
```bash
cd api

# 检查数据库容器状态
docker-compose ps pgsql

# 查看数据库日志
docker-compose logs pgsql

# 重启数据库服务
docker-compose restart pgsql
```

### 问题4: npm install失败

**解决方案**:
```bash
# 清理npm缓存
npm cache clean --force

# 删除node_modules和lock文件
rm -rf node_modules package-lock.json

# 重新安装
npm install
```

## 开发工作流

### 日常开发

1. **启动所有服务**（只需一次）
   ```bash
   cd api && docker-compose up -d && cd ..
   cd web && npm run dev &
   cd mobile && npm start
   ```

2. **进行开发**
   - 修改代码会自动热重载
   - API修改需要重启Docker容器：`docker-compose restart laravel.test`

3. **查看日志**
   ```bash
   # API日志
   cd api && docker-compose logs -f laravel.test
   
   # Web日志（在终端中查看）
   # Mobile日志（在Expo DevTools中查看）
   ```

### 数据库操作

```bash
cd api

# 创建迁移
docker-compose exec laravel.test php artisan make:migration create_tasks_table

# 运行迁移
docker-compose exec laravel.test php artisan migrate

# 回滚迁移
docker-compose exec laravel.test php artisan migrate:rollback

# 重置数据库
docker-compose exec laravel.test php artisan migrate:fresh --seed
```

## 下一步

- 📖 阅读 [README.md](./README.md) 了解项目详情
- 📚 查看 [DEVELOPMENT.md](./DEVELOPMENT.md) 获取开发指南
- 🐛 遇到问题？查看故障排除部分或提交Issue

