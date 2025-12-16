# 项目结构说明

本文档详细说明Tomato OKR项目的目录结构和文件组织。

## 根目录结构

```
tomato-okr/
├── api/                    # Laravel API后端
├── web/                    # Next.js Web前端
├── mobile/                 # Expo移动端应用
├── README.md              # 项目主文档
├── DEVELOPMENT.md         # 开发指南
├── QUICKSTART.md          # 快速启动指南
├── PROJECT_STRUCTURE.md   # 本文件
├── env.example            # 环境变量示例
├── start.sh               # 一键启动脚本
└── .gitignore            # Git忽略配置
```

## API目录结构 (Laravel)

```
api/
├── app/
│   ├── Http/
│   │   └── Controllers/
│   │       └── Api/       # API控制器
│   ├── Models/            # 数据模型
│   └── Services/          # 业务逻辑服务
├── bootstrap/
│   ├── app.php           # 应用启动文件
│   └── cache/            # 启动缓存
├── config/               # 配置文件
│   └── database.php      # 数据库配置
├── database/
│   ├── migrations/       # 数据库迁移文件
│   └── seeders/          # 数据填充文件
├── public/
│   └── index.php         # 应用入口文件
├── routes/
│   ├── api.php           # API路由定义
│   ├── web.php           # Web路由定义
│   └── console.php       # 控制台命令
├── storage/              # 存储目录
│   ├── framework/        # 框架文件
│   └── logs/             # 日志文件
├── tests/                # 测试文件
│   ├── Feature/          # 功能测试
│   └── Unit/             # 单元测试
├── vendor/                # Composer依赖
├── docker-compose.yml     # Docker配置
├── composer.json         # PHP依赖配置
├── .env                  # 环境变量（不提交）
└── README.md             # API文档
```

### 关键文件说明

- **docker-compose.yml**: Docker服务配置，包含Laravel、PostgreSQL、Redis
- **composer.json**: PHP依赖管理配置
- **routes/api.php**: API路由定义，所有API端点在此注册
- **config/database.php**: 数据库连接配置

## Web目录结构 (Next.js)

```
web/
├── src/
│   ├── app/              # Next.js App Router
│   │   ├── layout.tsx    # 根布局组件
│   │   ├── page.tsx      # 首页
│   │   └── globals.css   # 全局样式
│   ├── components/       # React组件
│   ├── lib/              # 工具函数库
│   └── hooks/            # 自定义React Hooks
├── public/               # 静态资源文件
├── node_modules/         # npm依赖
├── next.config.ts        # Next.js配置
├── tailwind.config.ts    # Tailwind CSS配置
├── tsconfig.json         # TypeScript配置
├── package.json          # npm依赖配置
├── .env.local           # 环境变量（不提交）
└── README.md            # Web文档
```

### 关键文件说明

- **src/app/**: Next.js 15的App Router目录，每个文件夹代表一个路由
- **next.config.ts**: Next.js配置文件
- **tailwind.config.ts**: Tailwind CSS配置
- **tsconfig.json**: TypeScript编译配置

## Mobile目录结构 (Expo)

```
mobile/
├── App.tsx              # 应用入口文件
├── app.json             # Expo配置
├── assets/              # 静态资源
│   ├── icon.png         # 应用图标
│   └── splash-icon.png  # 启动画面图标
├── screens/             # 页面组件
├── components/          # 可复用组件
├── navigation/          # 导航配置
├── services/            # API服务层
├── hooks/               # 自定义Hooks
├── utils/               # 工具函数
├── node_modules/        # npm依赖
├── package.json         # npm依赖配置
├── tsconfig.json        # TypeScript配置
├── .env                # 环境变量（不提交）
└── README.md           # Mobile文档
```

### 关键文件说明

- **App.tsx**: React Native应用的主入口组件
- **app.json**: Expo配置文件，包含应用元数据
- **screens/**: 页面组件目录，每个文件代表一个屏幕
- **components/**: 可复用的React Native组件

## 配置文件说明

### 环境变量文件

| 文件 | 位置 | 说明 |
|------|------|------|
| `.env` | `api/` | Laravel环境变量 |
| `.env.local` | `web/` | Next.js环境变量 |
| `.env` | `mobile/` | Expo环境变量 |

### Docker配置

- **docker-compose.yml**: 位于`api/`目录，定义所有Docker服务
  - `laravel.test`: Laravel应用容器
  - `pgsql`: PostgreSQL数据库容器
  - `redis`: Redis缓存容器

### 端口配置

| 服务 | 默认端口 | 配置文件 |
|------|---------|---------|
| API | 8080 | `api/.env` (APP_PORT) |
| Web | 3000 | Next.js默认 |
| PostgreSQL | 5432 | `api/.env` (FORWARD_DB_PORT) |
| Redis | 6379 | `api/.env` (FORWARD_REDIS_PORT) |

## 开发约定

### 命名规范

- **文件命名**: 
  - React组件: PascalCase (如 `UserProfile.tsx`)
  - 工具函数: camelCase (如 `formatDate.ts`)
  - 常量: UPPER_SNAKE_CASE (如 `API_BASE_URL`)

- **目录命名**:
  - 使用小写字母和连字符 (如 `user-profile/`)
  - 或使用小写字母 (如 `components/`)

### 代码组织

1. **API层**: 
   - 控制器放在 `app/Http/Controllers/Api/`
   - 模型放在 `app/Models/`
   - 业务逻辑放在 `app/Services/`

2. **Web层**:
   - 页面放在 `src/app/`
   - 组件放在 `src/components/`
   - 工具函数放在 `src/lib/`

3. **Mobile层**:
   - 页面放在 `screens/`
   - 组件放在 `components/`
   - API调用放在 `services/`

## 数据流

```
Mobile/Web App
    ↓ HTTP Request
API (Laravel)
    ↓ Query
PostgreSQL Database
    ↓ Cache
Redis Cache
```

## 版本控制

### Git忽略规则

- `node_modules/`: npm依赖
- `vendor/`: Composer依赖
- `.env*`: 环境变量文件
- `storage/`: Laravel存储文件（日志除外）
- `.next/`: Next.js构建文件
- `dist/`, `build/`: 构建输出

### 提交规范

建议使用Conventional Commits格式：

```
feat(api): 添加用户认证功能
fix(web): 修复登录页面样式问题
docs: 更新README文档
```

## 扩展项目

### 添加新功能模块

1. **API**: 
   - 创建控制器: `php artisan make:controller Api/ModuleController`
   - 创建模型: `php artisan make:model Module -m`
   - 定义路由: 在 `routes/api.php` 中添加

2. **Web**:
   - 创建页面: 在 `src/app/module/` 创建 `page.tsx`
   - 创建组件: 在 `src/components/` 创建组件

3. **Mobile**:
   - 创建屏幕: 在 `screens/` 创建 `ModuleScreen.tsx`
   - 添加导航: 在 `navigation/` 中配置路由

## 相关文档

- [README.md](./README.md) - 项目概述
- [QUICKSTART.md](./QUICKSTART.md) - 快速启动指南
- [DEVELOPMENT.md](./DEVELOPMENT.md) - 开发指南
- [api/README.md](./api/README.md) - API文档
- [web/README.md](./web/README.md) - Web文档
- [mobile/README.md](./mobile/README.md) - Mobile文档

