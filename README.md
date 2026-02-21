# flutter_harmony_starter

一个面向 Flutter + HarmonyOS（OpenHarmony）场景的工程模板，内置 Riverpod、路由、网络、序列化、本地化与常用基础能力，适合作为中大型项目的起步骨架。

## 项目简介

- 项目名称：`flutter_harmony_starter`
- 技术栈：Flutter、Hooks Riverpod、GoRouter、Dio、Retrofit、Freezed、Drift
- 平台：Android / iOS / HarmonyOS（含相关适配依赖）

## 快速开始

### 1) 获取依赖

```bash
flutter pub get
```

### 2) 生成代码

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3) 运行项目

```bash
flutter run
```

## 常用命令

### 本地化 key 生成

```bash
easy_localization:generate -S "assets/translations" -O "lib/generated" -o "locale_keys.g.dart" -f keys
```

## 目录结构（精简）

```text
lib/
  core/         # 主题、常量、DI、路由、服务
  data/         # 数据模型与数据层实现
  features/     # 业务模块
  shared/       # 公共 provider / utils / widgets
```

## 技术支持（有偿）

如你在以下方面需要支持，我可提供**有偿技术指导**：

- 项目定制
- 疑难问题排查
- 插件 HarmonyOS（OpenHarmony）适配与迁移
- 现有项目鸿蒙兼容性评估与改造建议

可通过添加QQ1757067887

## 请我喝杯咖啡 ☕

如果这个项目对你有帮助，欢迎支持一下。

### 微信收款码

![微信收款码](doc/wechat_qr.jpeg)

### 支付宝收款码

![支付宝收款码](doc/alipay_qr.jpeg)