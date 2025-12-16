# Tomato OKR API

Laravel API后端服务，基于Laravel Sail + Docker运行。

## 技术栈

- **框架**: Laravel 11
- **PHP版本**: 8.4
- **数据库**: PostgreSQL 16
- **缓存/队列**: Redis 7
- **容器化**: Docker + Laravel Sail

## 环境要求

- Docker Desktop
- Docker Compose

## 快速开始

### 1. 安装依赖

由于本地没有PHP环境，我们需要使用Docker来安装Composer依赖：

```bash
# 使用Docker运行Composer安装依赖
docker run --rm \
    -u "$(id -u):$(id -g)" \
    -v "$(pwd):/var/www/html" \
    -w /var/www/html \
    laravelsail/php84-composer:latest \
    composer install --ignore-platform-reqs
```

### 2. 配置环境变量

```bash
cp .env.example .env
```

编辑 `.env` 文件，确保以下配置正确：

```env
APP_PORT=8080
DB_DATABASE=tomato_okr
DB_USERNAME=sail
DB_PASSWORD=password
FORWARD_DB_PORT=5432
FORWARD_REDIS_PORT=6379
```

### 3. 生成应用密钥

```bash
docker run --rm \
    -u "$(id -u):$(id -g)" \
    -v "$(pwd):/var/www/html" \
    -w /var/www/html \
    laravelsail/php84-composer:latest \
    php artisan key:generate
```

### 4. 启动服务

```bash
./vendor/bin/sail up -d
```

如果vendor目录不存在，可以先使用Docker直接启动：

```bash
docker-compose up -d
```

### 5. 运行数据库迁移

```bash
./vendor/bin/sail artisan migrate
```

或者使用Docker：

```bash
docker-compose exec laravel.test php artisan migrate
```

## 常用命令

### Sail命令（推荐）

```bash
# 启动服务
./vendor/bin/sail up -d

# 停止服务
./vendor/bin/sail down

# 查看日志
./vendor/bin/sail logs

# 执行Artisan命令
./vendor/bin/sail artisan migrate
./vendor/bin/sail artisan tinker

# 执行Composer命令
./vendor/bin/sail composer install

# 执行NPM命令
./vendor/bin/sail npm install
```

### Docker Compose命令（如果Sail不可用）

```bash
# 启动服务
docker-compose up -d

# 停止服务
docker-compose down

# 查看日志
docker-compose logs -f laravel.test

# 执行Artisan命令
docker-compose exec laravel.test php artisan migrate

# 进入容器
docker-compose exec laravel.test bash
```

## 服务端口

- **API服务**: http://localhost:8080
- **PostgreSQL**: localhost:5432
- **Redis**: localhost:6379

## 项目结构

```
api/
├── app/                 # 应用核心代码
├── bootstrap/           # 启动文件
├── config/             # 配置文件
├── database/           # 数据库迁移和种子
├── public/             # 公共入口文件
├── resources/          # 视图和资源文件
├── routes/             # 路由定义
├── storage/            # 存储文件
├── tests/              # 测试文件
├── vendor/             # Composer依赖
├── docker-compose.yml  # Docker配置
└── .env                # 环境变量
```

## 开发指南

### 创建控制器

```bash
./vendor/bin/sail artisan make:controller Api/UserController
```

### 创建模型和迁移

```bash
./vendor/bin/sail artisan make:model User -m
```

### 运行测试

```bash
./vendor/bin/sail artisan test
```

## 注意事项

1. 首次启动可能需要下载Docker镜像，请耐心等待
2. 确保Docker Desktop正在运行
3. 如果端口冲突，可以在`.env`文件中修改`APP_PORT`、`FORWARD_DB_PORT`等配置
4. 数据库数据会持久化保存在Docker卷中

## 故障排除

### 端口被占用

修改`.env`文件中的端口配置：
- `APP_PORT`: API服务端口
- `FORWARD_DB_PORT`: PostgreSQL端口
- `FORWARD_REDIS_PORT`: Redis端口

### 权限问题

```bash
sudo chown -R $USER:$USER .
```

### 清理并重新开始

```bash
docker-compose down -v
docker-compose up -d
```

