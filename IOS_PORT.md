# MD3Music iOS 移植状态（实验性）

此分支把当前 Flutter/Rust 代码接入 iOS 的第一阶段：

- 为 Rust crate 增加 Apple iOS 静态库产物；
- 通过本地 Flutter iOS 插件把服务器和频谱 FFI 静态链接到 Runner；插件同时提供 Swift Package Manager 与 CocoaPods 描述。
- 生成包含 iOS 真机和 Apple Silicon 模拟器切片的 Rust XCFramework。
- iOS Dart FFI 从当前进程解析符号，而不是尝试打开 Android 的 `.so`；
- 由 macOS GitHub Actions 生成 Flutter iOS Runner、执行无签名设备构建，并打包 Sideloadly 可导入的 IPA。

## 构建

需 macOS、Xcode、Flutter 3.47.0+、Rust stable。仓库目前没有 iOS Runner 工程，首次构建会由脚本使用 `flutter create --platforms=ios` 生成。

```sh
bash scripts/prepare_ios_project.sh
flutter pub get
flutter build ios --release --no-codesign --config-only
(cd ios && pod install)
xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner -configuration Release \
  -sdk iphoneos -destination 'generic/platform=iOS' -derivedDataPath build/ios/derived \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY='' DEVELOPMENT_TEAM=''
```

GitHub Actions 可在 `Actions → iOS build (Sideloadly-ready IPA)` 手动运行。它会上传 `MD3Music-iOS-sideloadly.ipa`（结构完整但尚未签名）和 `.app` 备份。把 IPA 下载到 Windows 后，用 Sideloadly 选择该文件并以你自己的 Apple ID 签名安装；IPA 本身不是已签名、可直接安装的成品。要生成可直接分发的已签名 IPA，必须另行配置与目标设备匹配的 Apple 签名证书和 provisioning profile，不要把 Apple ID 密码或私钥提交到代码仓库。

## 尚未移植 / 尚未验证

此工作不等于完整的 Android 功能逐项移植。USB 独占音频、Vivo 音效、Android 桌面歌词/悬浮窗、通知与锁屏歌词扩展、Android 小组件、外部存储扫描、TV/车机入口，以及 Kotlin MethodChannel 专属功能均需要独立的 iOS 实现或在 iOS 界面中隐藏。基础在线 API、播放、歌词、本地文件与后台音频是否在当前依赖组合上可用，必须经 iOS CI 构建和真机测试确认；当前 Windows 工作站没有 Xcode，因此本地不能完成 iOS 编译或真机验收。

项目源代码按 AGPL-3.0 授权；上游免责声明和 API 服务条款仍适用。
