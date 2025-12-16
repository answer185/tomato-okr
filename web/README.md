# Tomato OKR Web

基于Next.js的Web前端应用。

## 技术栈

- **框架**: Next.js 15
- **语言**: TypeScript
- **样式**: Tailwind CSS
- **React版本**: 19

## 环境要求

- Node.js >= 18.17
- npm 或 yarn

## 快速开始

### 1. 安装依赖

```bash
npm install
```

### 2. 配置环境变量

创建 `.env.local` 文件：

```env
NEXT_PUBLIC_API_URL=http://localhost:8080/api
```

### 3. 启动开发服务器

```bash
npm run dev
```

应用将在 http://localhost:3000 启动

### 4. 构建生产版本

```bash
npm run build
npm start
```

## 项目结构

```
web/
├── src/
│   ├── app/              # Next.js App Router页面
│   │   ├── layout.tsx    # 根布局
│   │   ├── page.tsx      # 首页
│   │   └── globals.css   # 全局样式
│   └── components/       # React组件
├── public/               # 静态资源
├── next.config.ts        # Next.js配置
├── tailwind.config.ts    # Tailwind配置
└── tsconfig.json         # TypeScript配置
```

## 开发指南

### 创建新页面

在 `src/app` 目录下创建新的文件夹和 `page.tsx` 文件：

```typescript
// src/app/about/page.tsx
export default function About() {
  return <div>About Page</div>;
}
```

### 创建组件

在 `src/components` 目录下创建组件：

```typescript
// src/components/Button.tsx
export default function Button({ children }: { children: React.ReactNode }) {
  return <button>{children}</button>;
}
```

### API调用

使用环境变量配置API地址：

```typescript
const apiUrl = process.env.NEXT_PUBLIC_API_URL;
const response = await fetch(`${apiUrl}/users`);
```

## 常用命令

```bash
# 开发模式
npm run dev

# 构建生产版本
npm run build

# 启动生产服务器
npm start

# 代码检查
npm run lint
```

## 注意事项

1. 确保API后端服务已启动（默认端口8080）
2. 开发时修改代码会自动热重载
3. 使用TypeScript确保类型安全

