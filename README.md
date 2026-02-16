# Force Calculator

一个用于魔术演示的 Android 计算器玩具项目。界面和普通计算器一致，支持基础四则运算，同时包含隐藏的强制输入逻辑。

## 功能

- 普通计算：`+`、`-`、`*`、`/`、小数点、清空、退格、等号。
- 隐藏触发：根据当前值与当前时间（精确到分钟，格式 `yyyyMMddHHmm`）的大小关系，长按 `+` 或 `-` 触发强制输入模式。
- 强制输入：触发后每次点击任意按钮/区域都会被劫持为“差值数字串”的下一位。
- 自动退出：差值输入完成后自动退出强制模式，继续正常输入。

## 魔术模式规则

1. 记 `secret = 当前时间(yyyyMMddHHmm)`。
2. 记 `current = 当前显示值`（转整数采用向零取整）。
3. 长按 `+`：
   - 如果 `current < secret`，会先输入 `+`，再进入强制模式，注入 `secret - current` 的每一位。
   - 如果 `current >= secret`，只执行普通 `+`，不进入强制模式。
4. 长按 `-`：
   - 如果 `current > secret`，会先输入 `-`，再进入强制模式，注入 `current - secret` 的每一位。
   - 如果 `current <= secret`，只执行普通 `-`，不进入强制模式。
5. 强制输入结束后按 `=`，即可得到当前时间值，形成演示效果。

## 开发环境

- Flutter 3.41+
- Dart 3.11+
- JDK 17
- Android SDK

## 本地运行

```bash
flutter pub get
flutter run
```

## 测试

```bash
flutter test
```

## 构建 APK

```bash
flutter build apk --release
```

输出文件：`build/app/outputs/flutter-apk/app-release.apk`
