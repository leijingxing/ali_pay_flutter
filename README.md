# Alipay Flutter Clone (支付宝界面模拟)

本项目是一个使用 Flutter 开发的高保真支付宝 (Alipay) 移动端界面模拟应用。项目旨在学习和展示 Flutter 强大的 UI 构建能力，**不包含任何真实的金融交易或后端交互功能**。

## ✨ 核心功能 (Features)

本项目实现了支付宝 App 的四大核心页面：

### 1. 首页 (Home)
- **SliverAppBar 交互**：经典的蓝色头部，支持随滚动折叠/展开。
- **功能区**：顶部固定功能入口（扫一扫、收付款等）与 10 宫格快捷菜单。
- **动态组件**：模拟的滚动通知栏与内容卡片流。

### 2. 理财 (Finance)
- **资产隐私保护**：支持“总资产”数字的显示/隐藏切换（眼睛图标）。
- **市场行情**：模拟的股票指数涨跌红绿显示。
- **理财产品**：余额宝、基金等入口的布局展示。

### 3. 消息 (Message)
- **多类型消息**：区分系统通知（支付助手、服务提醒）与好友聊天。
- **列表交互**：标准的消息列表布局，带时间戳与未读状态模拟。

### 4. 我的 (Mine)
- **个人中心**：包含头像、会员等级展示。
- **资产概览**：余额、银行卡、芝麻信用等数据的卡片式展示。
- **通用菜单**：标准化的设置与功能列表。

## 🛠 技术栈 (Tech Stack)

- **Framework**: [Flutter](https://flutter.dev) (Dart)
- **Icons**: 
  - `font_awesome_flutter` (丰富图标库)
  - `cupertino_icons` (iOS 风格图标)
- **Architecture**: 
  - 基础的 MVC 分层结构 (`pages`, `widgets`, `models`).
  - 使用 `CustomScrollView` 和 `Sliver` 系列组件实现复杂滚动效果。

## 🚀 快速开始 (Getting Started)

确保你本地已安装 Flutter SDK 环境。

1. **获取代码**
   ```bash
   git clone <repository_url>
   cd ali_pay_flutter
   ```

2. **安装依赖**
   ```bash
   flutter pub get
   ```

3. **运行项目**
   连接 Android 模拟器/真机或 iOS 模拟器：
   ```bash
   flutter run
   ```

## ⚠️ 免责声明 (Disclaimer)

本项目仅供 **UI 学习与研究** 使用。
- 所有数据均为**本地模拟数据** (Mock Data)。
- **不涉及**任何真实资金交易、支付接口或账户登录功能。
- 请勿将本项目用于任何非法用途。

---
Developed with ❤️ by Gemini CLI