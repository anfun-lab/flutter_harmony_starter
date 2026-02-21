# Riverpod 结构

一个基于 MVVM 设计模式、使用 Riverpod 状态管理、Shared Preferences、Retrofit 网络请求、GoRouter 路由的 Flutter 项目模板。

## 项目初始化设置指南（重要！按顺序操作）

1. **替换 AndroidManifest.xml 后必须修改以下内容**：
   - 修改 `android:label` 为你的 App 名称
   - 修改深链（Deep Linking）的 host 名称：
     - Android：打开 `android/app/src/main/AndroidManifest.xml`，搜索 `<!-- Deep linking -->`，把 `android:host="flutterbooksample.com"` 改为你的域名（如 `yourdomain.com`），http 和 https 方案都要改。
     - iOS：打开 `ios/Runner/Info.plist`，搜索 `flutterbooksample.com`，全部替换成你的域名。

2. **修改包名和 App 名称（推荐顺序执行）**：
   ```bash
   flutter pub run change_app_package_name:main com.yourcompany.yourapp
   flutter pub global run rename --bundleId com.yourcompany.yourapp
   flutter pub global run rename --appname "你的App名称"
   ```
   然后全局搜索替换旧包名（如 `package:app`）为新包名（`package:yourapp`）。

3. **修改 pubspec.yaml 中的 name 字段和 main.dart 中的 App 名称**。

4. **安装并生成代码必需工具**：
   ```bash
   dart pub global activate flutter_gen
   dart pub global activate build_runner
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

5. **Android 添加网络权限**（AndroidManifest.xml）：
   ```xml
   <uses-permission android:name="android.permission.INTERNET"/>
   ```

6. **安装并运行 custom_lint（代码规范检查）**：
   ```bash
   # 全局安装（只需一次）
   dart pub global activate custom_lint
   
   # 在项目中运行检查
   dart run custom_lint
   ```

7. **更新数字资产链接文件（用于 Android App Links 验证）**：
   - 修改 `android/app/src/main/res/raw/assetlinks.json` 中的域名和 SHA256 指纹
   - 上传到你的域名根目录下的 `.well-known/assetlinks.json`

8. （原第8步缺失，跳过）

9. **正式打包前请严格遵循 Flutter 官方 Android 发布指南**：
   https://docs.flutter.dev/deployment/android  
   然后配置好 `key.properties` 和签名密钥。

10. **Mac 获取发布版（Release）证书指纹**：
    ```bash
    keytool -list -v -alias 你的密钥别名 -keystore /路径/到/your-release-keystore.jks
    ```

11. **Mac 获取调试版（Debug）证书指纹**：
    ```bash
    keytool -list -v -alias androiddebugkey -keystore ~/.android/debug.keystore
    ```

12. **iOS 推送通知配置**（强烈推荐看这个视频一步步操作）：
    https://youtu.be/Hg1ZJjWzRxs?feature=shared

13. **如果要支持 Web 平台**：
    ```bash
    gcloud init
    gsutil cors set cors.json gs://你的-storage-bucket
    ```

14. **深链（App Links）托管 assetlinks.json 最快方法**（推荐）：
    https://medium.com/androiddevelopers/android-app-links-deploy-assetlinks-json-in-minutes-d7082dffcac

完成以上所有步骤后，你的 Riverpod + MVVM 项目结构就完全准备好了，可以开始愉快地开发啦！如果有任何步骤卡住，欢迎随时提问。

## 其他

### 国际化生产
运行
```
easy_localization:generate -S "assets/translations" -O "lib/generated" -o "locale_keys.g.dart" -f keys
```