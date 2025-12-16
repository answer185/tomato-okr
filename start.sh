#!/bin/bash

set -e

echo "🍅 启动Tomato OKR项目..."

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 检查Docker是否运行
if ! docker ps > /dev/null 2>&1; then
    echo -e "${RED}❌ Docker未运行，请先启动Docker Desktop${NC}"
    exit 1
fi

# 检查Node.js版本
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo -e "${YELLOW}⚠️  Node.js版本过低，建议使用18.17或更高版本${NC}"
fi

# 启动API服务
echo -e "\n${GREEN}1. 启动API服务...${NC}"
cd api

# 检查vendor目录
if [ ! -d "vendor" ]; then
    echo "安装Composer依赖..."
    docker run --rm \
        -u "$(id -u):$(id -g)" \
        -v "$(pwd):/var/www/html" \
        -w /var/www/html \
        laravelsail/php84-composer:latest \
        composer install --ignore-platform-reqs || {
        echo -e "${YELLOW}⚠️  Composer安装失败，尝试使用docker-compose启动...${NC}"
    }
fi

# 配置环境变量
if [ ! -f .env ]; then
    echo "配置环境变量..."
    if [ -f env.example ]; then
        cp env.example .env
    else
        echo "APP_NAME=\"Tomato OKR API\"
APP_ENV=local
APP_KEY=
APP_DEBUG=true
APP_URL=http://localhost:8080
APP_PORT=8080
FORWARD_DB_PORT=5432
FORWARD_REDIS_PORT=6379
DB_CONNECTION=pgsql
DB_HOST=pgsql
DB_PORT=5432
DB_DATABASE=tomato_okr
DB_USERNAME=sail
DB_PASSWORD=password
REDIS_HOST=redis
REDIS_PORT=6379" > .env
    fi
    
    # 生成应用密钥
    if command -v docker-compose > /dev/null 2>&1; then
        docker-compose up -d
        sleep 10
        docker-compose exec -T laravel.test php artisan key:generate || true
    fi
fi

# 启动Docker服务
echo "启动Docker容器..."
docker-compose up -d

echo "等待服务启动..."
sleep 15

# 运行数据库迁移
echo "运行数据库迁移..."
docker-compose exec -T laravel.test php artisan migrate --force || echo "迁移可能已运行"

echo -e "${GREEN}✅ API服务已启动: http://localhost:8080${NC}"
cd ..

# 启动Web服务
echo -e "\n${GREEN}2. 启动Web服务...${NC}"
cd web

if [ ! -d "node_modules" ]; then
    echo "安装npm依赖..."
    npm install
fi

if [ ! -f .env.local ]; then
    echo "NEXT_PUBLIC_API_URL=http://localhost:8080/api" > .env.local
fi

echo -e "${GREEN}✅ Web服务启动中...${NC}"
echo -e "${YELLOW}   访问: http://localhost:3000${NC}"
npm run dev &
WEB_PID=$!
cd ..

# 启动移动端服务
echo -e "\n${GREEN}3. 配置移动端服务...${NC}"
cd mobile

if [ ! -d "node_modules" ]; then
    echo "安装npm依赖..."
    npm install
fi

if [ ! -f .env ]; then
    echo "EXPO_PUBLIC_API_URL=http://localhost:8080/api" > .env
fi

cd ..

echo -e "\n${GREEN}🎉 API和Web服务已启动！${NC}"
echo -e "\n服务地址："
echo -e "  ${GREEN}API:${NC}    http://localhost:8080"
echo -e "  ${GREEN}Web:${NC}    http://localhost:3000 (PID: $WEB_PID)"
echo -e "\n${YELLOW}移动端服务需要单独启动（交互式）：${NC}"
echo -e "  ${GREEN}cd mobile && npm start${NC}"
echo -e "  然后使用Expo Go扫描二维码在手机上预览"
echo -e "\n停止服务："
echo -e "  ${YELLOW}API:${NC}    cd api && docker-compose down"
echo -e "  ${YELLOW}Web:${NC}    kill $WEB_PID 或 pkill -f 'next dev'"
echo -e "  ${YELLOW}Mobile:${NC} 在移动端终端按 Ctrl+C"

