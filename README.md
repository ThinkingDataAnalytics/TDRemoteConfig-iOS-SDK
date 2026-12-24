# TDRemoteConfig SDK for iOS
![output](https://user-images.githubusercontent.com/53337625/205621683-ed9b97ef-6a52-4903-a2c0-a955dddebb7d.png)

This is the [ThinkingData](https://www.thinkingdata.cn)™ SDK for iOS.

## Swift Package Manager

SwiftPM 接入需要 Swift tools 5.10 或以上版本，最低支持 iOS 12。CocoaPods 的最低版本保持不变。

1. 在 Xcode 的 **File → Add Package Dependencies** 输入 `https://github.com/ThinkingDataAnalytics/TDRemoteConfig-iOS-SDK.git`，选择包含 `Package.swift` 的版本。
2. 只需将 `TDRemoteConfig` 产品添加到 App target。SwiftPM 会引入 ThinkingSDK 3.6.3 及其依赖 ThinkingDataCore。
3. 在 App target 的 **Other Linker Flags** 中保留 `$(inherited)` 并添加 `-ObjC`，确保静态库中的分类和运行时路由类被加载。避免通过 CocoaPods 或手动方式重复链接相同 SDK。

```swift
import TDRemoteConfig

print(TDRemoteConfig.version())
```

## CocoaPods

使用 ThinkingDataSpecs 中已发布的版本时，在 Podfile 顶部按顺序添加以下源，在应用 target 中声明依赖。

```ruby
source 'https://github.com/ThinkingDataAnalytics/ThinkingDataSpecs.git'
source 'https://cdn.cocoapods.org/'

pod 'TDRemoteConfig'
```
