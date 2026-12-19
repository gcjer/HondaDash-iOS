# HondaDash

**在 iPhone 上启动本机 CarPlay，并投送到本田系摩托车仪表屏。**

HondaDash 是一个全新的独立 iOS 项目，面向五羊本田、新大洲本田等采用 PXC / EasyConn 协议的本田系仪表，把 CarPlay 导航、音乐和触控画面直接显示在摩托车仪表上。

> 非本田官方应用。Honda 为本田技研工业株式会社的商标；本项目仅用于个人设备适配与学习交流。

[English](README.en.md) · **简体中文**

[官网 hondadash.us](https://hondadash.us) · [下载页面](https://hondadash.us/download/) · [GitHub Releases](https://github.com/gcjer/HondaDash-iOS/releases) · [问题反馈](https://github.com/gcjer/HondaDash-iOS/issues)

<p align="center"><a href="https://hondadash.us"><img src="docs/screenshots/app-home.jpg" alt="HondaDash iOS 首页" width="360"></a></p>


[![Platform: iOS 16–18](https://img.shields.io/badge/iOS-16.0--18.x-blue)](#下载与安装)
[![Version](https://img.shields.io/badge/version-0.1.9-brightgreen)](https://github.com/gcjer/HondaDash-iOS/releases/latest)
[![License: AGPL-3.0](https://img.shields.io/badge/license-AGPL--3.0-orange)](LICENSE)

---

## 主要特性

### 本田仪表 CarPlay 投屏

- 支持五羊本田、新大洲本田及其他 PXC / EasyConn 协议仪表
- 支持触屏仪表（如 NWZ150）直接在仪表上点按、滑动操作 CarPlay
- 仪表上报尺寸自动学习，尺寸自适应，换车型无需手动配置
- 支持自定义仪表尺寸、画面位置（贴顶 / 居中 / 贴底）、图标大小
- 仪表上报夜间状态时自动切换 CarPlay 深色外观
- 网络自适应：仪表 IP 留空时按本机 Wi-Fi 网段推断网关
- 保留浏览器模式，可在本机或局域网浏览器查看画面，用于验证与调试

### 全新仪表盘 UI

- 三 Tab 结构：**显示设置 / WiFi 设置 / 设置**
- 深色玻璃风格与浅色模式自适应
- 首页车辆卡片：
  - 当前车型、颜色、年份、FPS
  - 车型图片区与状态区固定布局，不遮挡、不挤压
  - 左侧显示 `Wi-Fi / 仪表 / 投屏` 三项状态
  - 仪表状态每 5 秒检测一次真实连接状态
  - 投屏状态只根据真实仪表推流状态显示，不把本机预览误报为投屏
- 本机 CarPlay 视频出现后自动滚动到视频区域，全屏 / 画中画 / 控制条不被 Tab 栏遮挡

### 官方车型库（GitHub 远程更新）

- 车型库托管在本仓库 `docs/catalog/`，App 不内置车型图片
- GitHub Pages：<https://gcjer.github.io/HondaDash-iOS/catalog/manifest.json>
- 当前内置官方车型数据：
  - 五羊本田 65 款
  - 新大洲本田 48 款（含 13 款出口车型）
  - 共 113 款车型、391 个颜色条目
- 分类：踏板 / 跨骑 / 弯梁 / 电动 / 公务 / 联名与其他
- 支持多色车型选择颜色
- 所有车型图自动裁边并统一到 600×400 透明画布，首页显示大小一致
- 支持搜索、品牌筛选、下拉刷新，按需下载并缓存图片
- 后续更新车型库只需修改 `docs/catalog/`，不会触发 App 构建

### 车辆卡片自定义

- 默认车辆图：Honda 官方翅膀标
- 支持从相册选择自己的车型图片
- 支持从官方车型库选择品牌、车型、颜色
- 可手动编辑品牌/车系、车型、颜色、年份
- 默认车辆名称：`Honda`
- 默认 CarPlay 车辆按钮图标：Honda logo

### 应用内更新与 GitHub 加速

- `设置 → 关于与支持 → 检查更新`
- 支持应用内检查更新、下载 IPA、SHA-256 校验、分享或保存文件
- 设置页提供 `GitHub 下载加速` 开关，默认开启
- 更新元数据和 IPA 下载优先走加速镜像，失败自动回退 GitHub 直连
- 下载完成后仍需使用签名工具签名并安装

### 其他功能

- 打开 App 前台自动检测车机并启动 CarPlay（可关闭）
- 快捷指令：`启动投屏` / `停止投屏`
- 后台保持与画中画
- Wi-Fi 预设管理
- 内置 MFi 身份，发布包无需单独导入证书

---

## 界面与设置

### 显示设置

- 首页车辆卡片与状态
- `启动 CarPlay` / `停止 CarPlay`
- 本机视频预览、全屏、画中画、CarPlay 控制条
- 显示设置入口（车机画面、画面位置、图标大小、当前输出、首页车辆）

### WiFi 设置

- 当前 Wi-Fi 预设信息
- 已保存 Wi-Fi 预设列表
- 添加 Wi-Fi / 编辑网络 / 管理预设（左滑删除）
- 连接步骤说明

### 设置

当前精简为 4 组：

1. **连接与输出**
   - 当前输出
   - 输出设置
   - Wi-Fi 与网络（跳转 WiFi 设置 Tab）
   - HTTPS 设置（浏览器模式）

2. **CarPlay 与车辆**
   - 画面
   - 车辆
   - 声音
   - 驾驶位
   - CarPlay 外观

3. **后台与高级**
   - 锁屏与后台继续运行
   - 画中画开启时机
   - GitHub 下载加速
   - 诊断与实验

4. **帮助与关于**
   - 使用说明
   - 关于与支持
     - 检查更新
     - 版本记录
     - 支持作者
     - 关注作者
     - GitHub 链接

---

## 下载与安装

从 [Releases](https://github.com/gcjer/HondaDash-iOS/releases/latest) 下载最新的 `HondaDash-unsigned.ipa`。

- 包名：`com.gcjer.HondaDash`
- 应用名：`HondaDash`
- 需要 iOS / iPadOS **16.0 – 18.x**，arm64
- **iOS 26 暂不支持**（本机 CarPlay 私有接收链路在 iOS 26 上失效）
- IPA 为未签名包，请使用 Sideloadly / AltStore / 全能签等工具自签安装
- IPA 已内置 MFi 身份文件，不需要单独导入证书

### 从旧 CarWithin 升级

HondaDash 是全新项目，不是旧 CarWithin 的原地升级：

- Bundle ID 已从 `com.gcjer.CarWithinWuyang` 改为 `com.gcjer.HondaDash`
- 不能覆盖安装旧 CarWithin，会安装为独立 App
- 安装后需要重新设置车机 Wi-Fi：
  1. 在 iPhone `设置 → 无线局域网` 重新加入仪表/车机 Wi-Fi
  2. 打开 HondaDash 的 `WiFi 设置`，选择或添加对应 Wi-Fi 预设
  3. 回到首页点击 `启动 CarPlay`
- 旧 CarWithin 的偏好设置、Wi-Fi 预设、自定义车型图不会自动迁移
- 如 CarPlay 车辆配对异常：`设置 → 通用 → CarPlay → 我的车`，删除旧的虚拟车辆条目后重新连接

---

## 使用步骤（本田仪表）

1. 在仪表上打开「手机互联 / 投屏」页面，保持在等待状态
2. iPhone 加入仪表的 Wi-Fi（常见 `192.168.0.x` 或 `192.168.49.x`）
3. 打开 HondaDash，确认 `WiFi 设置` 中已选择对应网络
4. 回到首页，点击 `启动 CarPlay`
5. 看到画面后即可在仪表上触摸操作

> 顺序很重要：先启动投屏，再播放蓝牙音乐。A2DP 音频路由可能让 CarPlay 会话建立失败。

### 尺寸或画面位置不合适

```
设置 → CarPlay 与车辆 → 画面
  车机尺寸：自动 / 480×624 / 480×320 / 800×480 / 1024×600 / 640×854 / 800×1066 / 自定义
  画面位置：贴顶 / 居中 / 贴底
```

- 支持分隔符：`x`、`×`、`*`、`,`、`，`
- 自定义尺寸范围 64–4096，宽高自动向下取偶数
- 改完设置后需要停止并重新启动 CarPlay 生效
- 换车后可使用「探测仪表尺寸」或「清除学习记录」

---

## 车型库数据更新

车型库位于本仓库：

```text
docs/catalog/
  manifest.json
  wuyang-honda/models.json
  wuyang-honda/images/*.png
  sundiro-honda/models.json
  sundiro-honda/images/*.png
```

App 通过 GitHub Pages 读取 `manifest.json` 和分类车型数据，并按需下载图片；图片缓存在 App 本地。车型库更新后，下次刷新会检测 `updatedAt` 并清理旧图片缓存。

---

## 故障排查

**点击启动后一直显示正在连接 / 没有画面**

- 确认 iPhone 当前连接的是仪表 Wi-Fi，不是家庭 Wi-Fi
- 确认仪表停在投屏等待页面
- 确认仪表 IP 正确（通常为同网段 `.1`，可在 `设置 → CarPlay 与车辆 → 车辆` 或输出设置查看）

**首页仪表显示未连接**

- 仪表状态每 5 秒检测一次真实连接
- 家用 Wi-Fi 未连接仪表时显示 `未连接` 属于正常现象
- 连接仪表 Wi-Fi 并打开仪表投屏页面后会变为 `已连接`

**点击启动后 CarPlay 起不来（日志里 0x4301 反复重试）**

- iPhone 里可能残留旧虚拟配件配对记录
- `设置 → 通用 → CarPlay → 我的车` 删除与本 App 相关的条目，再回 App 重试

**画面卡顿掉帧**

- 检查渲染尺寸与仪表上报尺寸是否一致
- 不一致时每帧都会缩放，建议重新探测尺寸并重启投屏

**安装后打不开 / 闪退**

- 签名或信任未完成，重新侧载
- 或在 `设置 → 通用 → VPN 与设备管理` 信任开发者证书

**检查更新失败**

- 可在 `设置 → 后台与高级 → GitHub 下载加速` 关闭加速后重试
- GitHub API 可能触发匿名请求频率限制，稍后重试即可

---

## 开发与构建

```bash
# 生成 Xcode 工程
python3 Tools/generate_project.py

# 构建 iOS 未签名 Release（需要 macOS + Xcode）
xcodebuild -project TDSCarKit.xcodeproj -scheme TDSCarKit \
  -configuration Release -sdk iphoneos \
  CODE_SIGNING_ALLOWED=NO
```

GitHub Actions 会自动：

- 从 Secrets 注入内置 MFi 身份文件
- 生成 Xcode 工程
- 编译 arm64 未签名版本
- 校验 Bundle ID / 版本 / MFi 文件
- 打包 `HondaDash-unsigned.ipa`

核心协议代码位于 `Sources/TDSCarKitCore/`，App 入口与界面位于 `App/`。

---

## 致谢与许可

HondaDash 是一个独立项目，部分协议与思路参考了上游开源项目 [xmz28/CarWithin](https://github.com/xmz28/CarWithin) v1.0.6。

- 许可证：[AGPL-3.0](LICENSE)
- 原作者：xmz28
- HondaDash 作者：gcjer ｜ 抖音：贝贝南瓜狗
- 项目地址：<https://github.com/gcjer/HondaDash-iOS>
- 问题反馈：<https://github.com/gcjer/HondaDash-iOS/issues>
