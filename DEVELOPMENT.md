# 开发指南

本文档提供详细的开发配置和最佳实践。

## 目录

- [环境配置](#环境配置)
- [开发流程](#开发流程)
- [API开发](#api开发)
- [Web开发](#web开发)
- [移动端开发](#移动端开发)
- [数据库管理](#数据库管理)
- [调试技巧](#调试技巧)

## 环境配置

### 1. Node.js版本管理

项目推荐使用Node.js 18.17或更高版本。使用nvm管理版本：

```bash
# 查看已安装版本
nvm list

# 安装指定版本
nvm install 18.17.0

# 使用指定版本
nvm use 18.17.0

# 设置为默认版本
nvm alias default 18.17.0
```

### 2. Docker配置

确保Docker Desktop已启动并运行正常：

```bash
# 检查Docker状态
docker ps

# 检查Docker Compose版本
docker-compose --version
```

### 3. 端口配置

默认端口配置（可在各项目配置文件中修改）：

| 服务 | 默认端口 | 配置文件 |
|------|---------|---------|
| API | 8080 | `api/.env` (APP_PORT) |
| Web | 3000 | `web/package.json` (dev script) |
| PostgreSQL | 5432 | `api/.env` (FORWARD_DB_PORT) |
| Redis | 6379 | `api/.env` (FORWARD_REDIS_PORT) |

## 开发流程

### 首次启动

1. **启动后端API**
   ```bash
   cd api
   docker-compose up -d
   docker-compose exec laravel.test php artisan migrate
   ```

2. **启动Web前端**
   ```bash
   cd web
   npm install
   npm run dev
   ```

3. **启动移动端**
   ```bash
   cd mobile
   npm install
   npm start
   ```

### 日常开发

1. 确保Docker服务运行：`docker-compose ps`
2. 启动需要的服务（API/Web/Mobile）
3. 进行开发，代码会自动热重载
4. 提交代码前运行测试和lint检查

## API开发

### 项目结构

```
api/
├── app/
│   ├── Http/
│   │   └── Controllers/    # 控制器
│   ├── Models/             # 模型
│   └── Services/           # 业务逻辑
├── database/
│   ├── migrations/         # 数据库迁移
│   └── seeders/            # 数据填充
├── routes/
│   └── api.php             # API路由
└── tests/                  # 测试文件
```

### 创建API端点

1. **创建控制器**
   ```bash
   docker-compose exec laravel.test php artisan make:controller Api/TaskController --api
   ```

2. **创建模型和迁移**
   ```bash
   docker-compose exec laravel.test php artisan make:model Task -m
   ```

3. **定义路由** (`routes/api.php`)
   ```php
   Route::apiResource('tasks', TaskController::class);
   ```

4. **运行迁移**
   ```bash
   docker-compose exec laravel.test php artisan migrate
   ```

### API测试

```bash
# 使用Tinker测试
docker-compose exec laravel.test php artisan tinker

# 运行测试
docker-compose exec laravel.test php artisan test
```

## Web开发

### 项目结构

```
web/
├── src/
│   ├── app/                # Next.js App Router
│   │   ├── (auth)/         # 路由组
│   │   └── api/            # API路由
│   ├── components/         # React组件
│   ├── lib/                # 工具函数
│   └── hooks/              # React Hooks
└── public/                 # 静态资源
```

### 创建页面

1. **使用App Router**（推荐）
   ```typescript
   // src/app/tasks/page.tsx
   export default function TasksPage() {
     return <div>Tasks</div>;
   }
   ```

2. **创建API路由**
   ```typescript
   // src/app/api/tasks/route.ts
   export async function GET() {
     return Response.json({ tasks: [] });
   }
   ```

### 状态管理

推荐使用以下方案：

- **服务端状态**: React Query / SWR
- **客户端状态**: Zustand / Jotai
- **表单状态**: React Hook Form

## 移动端开发

### 项目结构

```
mobile/
├── App.tsx                 # 应用入口
├── screens/                # 页面组件
├── components/             # 可复用组件
├── navigation/             # 导航配置
├── services/               # API服务
└── hooks/                  # 自定义Hooks
```

### 导航设置

推荐使用React Navigation：

```bash
npm install @react-navigation/native @react-navigation/native-stack
npx expo install react-native-screens react-native-safe-area-context
```

### 状态管理

推荐使用：

- **服务端状态**: React Query
- **客户端状态**: Zustand
- **表单状态**: React Hook Form

## 数据库管理

### 连接数据库

```bash
# 使用Docker进入PostgreSQL
docker-compose exec pgsql psql -U sail -d tomato_okr
```

### 常用操作

```sql
-- 查看所有表
\dt

-- 查看表结构
\d table_name

-- 执行SQL查询
SELECT * FROM users;
```

### 数据库迁移

```bash
# 创建迁移
docker-compose exec laravel.test php artisan make:migration create_tasks_table

# 运行迁移
docker-compose exec laravel.test php artisan migrate

# 回滚迁移
docker-compose exec laravel.test php artisan migrate:rollback

# 重置数据库
docker-compose exec laravel.test php artisan migrate:fresh --seed
```

## 调试技巧

### API调试

1. **查看日志**
   ```bash
   docker-compose logs -f laravel.test
   ```

2. **使用Tinker**
   ```bash
   docker-compose exec laravel.test php artisan tinker
   ```

3. **启用调试模式**
   在 `api/.env` 中设置：
   ```env
   APP_DEBUG=true
   LOG_LEVEL=debug
   ```

### Web调试

1. **浏览器开发者工具**
   - Chrome DevTools
   - React DevTools扩展

2. **Next.js调试**
   ```bash
   # 查看构建分析
   npm run build
   npm run start
   ```

### 移动端调试

1. **React Native Debugger**
   ```bash
   npm install -g react-native-debugger
   ```

2. **Expo DevTools**
   访问 http://localhost:19002

3. **远程调试**
   - iOS: Safari Web Inspector
   - Android: Chrome DevTools

## 代码规范

### API (Laravel)

- 遵循PSR-12编码标准
- 使用Laravel Pint格式化代码：
  ```bash
  docker-compose exec laravel.test ./vendor/bin/pint
  ```

### Web/Mobile (TypeScript)

- 使用ESLint检查代码
- 使用Prettier格式化代码
- 遵循React最佳实践

```bash
# Web
cd web && npm run lint

# Mobile
cd mobile && npm run lint
```

## 性能优化

### API优化

1. **数据库查询优化**
   - 使用Eager Loading避免N+1问题
   - 添加数据库索引
   - 使用查询缓存

2. **API响应优化**
   - 使用API资源类
   - 实现分页
   - 启用响应压缩

### Web优化

1. **Next.js优化**
   - 使用Server Components
   - 实现代码分割
   - 优化图片加载

2. **性能监控**
   ```bash
   npm run build
   # 查看构建分析
   ```

### 移动端优化

1. **性能优化**
   - 使用FlatList替代ScrollView
   - 实现图片懒加载
   - 优化重渲染

2. **包大小优化**
   ```bash
   npx expo export
   ```

## 常见问题

### Docker相关问题

**问题**: 容器无法启动
```bash
# 解决方案
docker-compose down
docker-compose up -d --force-recreate
```

**问题**: 端口被占用
```bash
# 查看占用端口的进程
lsof -i :8080
# 修改配置文件中的端口
```

### 依赖问题

**问题**: npm install失败
```bash
# 清理缓存
npm cache clean --force
rm -rf node_modules package-lock.json
npm install
```

**问题**: Composer依赖问题
```bash
# 使用Docker运行Composer
docker run --rm -v $(pwd):/app composer install
```

## 参考资料

- [Laravel文档](https://laravel.com/docs)
- [Next.js文档](https://nextjs.org/docs)
- [Expo文档](https://docs.expo.dev)
- [React Native文档](https://reactnative.dev/docs)

