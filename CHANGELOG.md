### v1.3.4
**日期** 2026/12/22

**依赖** `ThinkingSDK 3.6.3`（传递依赖 `ThinkingDataCore 1.3.9`）

**更新说明**

* 新增 Swift Package Manager 接入支持，自动引入 ThinkingSDK 和 ThinkingDataCore。SwiftPM 最低支持 iOS 12。
* 支持按消息触发时的用户身份上报应用内消息回执。
* 修复切换账号后，旧账号延迟返回的配置可能覆盖当前账号配置、导致应用内消息显示旧正文的问题。

### v1.3.3
**Date:** 2026/11/23

**Notes:**

* Store template configurations in compact JSON files instead of UserDefaults.
* Migrate existing template caches and remove the legacy entries after the file write succeeds.

### v1.3.2
**Date:** 2026/08/04

**Notes:**

* Version bump to 1.3.2

### v1.2.0
**Date:** 2025/03/13

**Notes:**

* Supports client params

### v1.0.0
**Date:** 2024/11/05

**Notes:**

* Release remote config
