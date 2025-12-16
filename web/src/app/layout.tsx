import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Tomato OKR",
  description: "番茄工作法 + OKR目标管理应用",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="zh-CN">
      <body>{children}</body>
    </html>
  );
}

