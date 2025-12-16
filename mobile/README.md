# Tomato OKR Mobile

基于Expo的移动端应用（iOS/Android）。

## 技术栈

- **框架**: Expo SDK
- **语言**: TypeScript
- **React Native**: 最新版本

## 环境要求

- Node.js >= 18.17
- npm 或 yarn
- Expo Go App（用于开发测试）
  - iOS: [App Store](https://apps.apple.com/app/expo-go/id982107779)
  - Android: [Google Play](https://play.google.com/store/apps/details?id=host.exp.exponent)

## 快速开始

### 1. 安装依赖

```bash
npm install
```

### 2. 配置环境变量

创建 `.env` 文件：

```env
EXPO_PUBLIC_API_URL=http://localhost:8080/api
```

### 3. 启动开发服务器

```bash
npm start
```

或者使用特定平台：

```bash
# iOS模拟器（需要macOS和Xcode）
npm run ios

# Android模拟器（需要Android Studio）
npm run android

# Web浏览器
npm run web
```

### 4. 使用Expo Go测试

1. 在手机上安装Expo Go应用
2. 运行 `npm start` 后会显示二维码
3. 使用Expo Go扫描二维码即可在手机上预览

## 项目结构

```
mobile/
├── App.tsx              # 应用入口文件
├── app.json             # Expo配置
├── components/          # React Native组件
├── screens/             # 页面组件
├── navigation/          # 导航配置
├── services/            # API服务
└── utils/               # 工具函数
```

## 开发指南

### 创建新页面

在 `screens` 目录下创建新文件：

```typescript
// screens/HomeScreen.tsx
import { View, Text } from 'react-native';

export default function HomeScreen() {
  return (
    <View>
      <Text>Home Screen</Text>
    </View>
  );
}
```

### API调用

使用环境变量配置API地址：

```typescript
const apiUrl = process.env.EXPO_PUBLIC_API_URL;
const response = await fetch(`${apiUrl}/users`);
```

### 安装常用库

```bash
# 导航
npx expo install @react-navigation/native @react-navigation/native-stack

# 状态管理
npm install @tanstack/react-query

# UI组件
npm install react-native-paper
```

## 常用命令

```bash
# 启动开发服务器
npm start

# iOS开发
npm run ios

# Android开发
npm run android

# Web开发
npm run web

# 构建生产版本
npx expo build:android
npx expo build:ios
```

## 构建和发布

### Android

```bash
# 构建APK
npx expo build:android -t apk

# 构建AAB（用于Google Play）
npx expo build:android -t app-bundle
```

### iOS

```bash
# 构建IPA（需要Apple Developer账号）
npx expo build:ios
```

## 注意事项

1. 确保API后端服务已启动（默认端口8080）
2. 开发时修改代码会自动热重载
3. 使用TypeScript确保类型安全
4. iOS开发需要macOS和Xcode
5. Android开发需要Android Studio和Android SDK

## 故障排除

### Metro bundler错误

```bash
# 清理缓存
npx expo start -c
```

### 端口被占用

修改 `app.json` 中的 `expo.port` 配置

### 网络请求失败

确保手机和开发机器在同一网络，或使用tunnel模式：

```bash
npx expo start --tunnel
```

