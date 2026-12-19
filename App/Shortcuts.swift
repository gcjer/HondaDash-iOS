import AppIntents
import Foundation

extension Notification.Name {
    /// 快捷指令请求启动投屏。由 ReceiverViewController 监听并执行。
    static let carwithinStartProjection = Notification.Name("CarWithin.startProjection")
    /// 快捷指令请求停止投屏。
    static let carwithinStopProjection = Notification.Name("CarWithin.stopProjection")
}

/// 快捷指令动作：启动投屏。
///
/// openAppWhenRun 必须为 true：CarPlay 接收依赖 App 进程持有 iAP2 端点，
/// iOS 不允许第三方 App 在后台凭空发布配件，所以动作会先把 App 带到前台，
/// 再自动开始投屏。
struct StartProjectionIntent: AppIntent {
    static var title: LocalizedStringResource = "启动投屏"
    static var description = IntentDescription(
        "打开 HondaDash 并开始投屏。需要手机已连接车机 Wi-Fi，且仪表停在投屏等待页。"
    )
    static var openAppWhenRun = true

    func perform() async throws -> some IntentResult {
        NotificationCenter.default.post(name: .carwithinStartProjection, object: nil)
        // 不返回 ProvidesDialog 的 dialog，否则快捷指令/自动化运行时会弹出“完成”确认窗。
        return .result()
    }
}

/// 快捷指令动作：停止投屏。
struct StopProjectionIntent: AppIntent {
    static var title: LocalizedStringResource = "停止投屏"
    static var description = IntentDescription("停止当前投屏，并断开与仪表的连接。")
    static var openAppWhenRun = true

    func perform() async throws -> some IntentResult {
        NotificationCenter.default.post(name: .carwithinStopProjection, object: nil)
        return .result()
    }
}

/// 把动作暴露给「快捷指令」App 与 Siri。
struct CarWithinShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: StartProjectionIntent(),
            phrases: [
                "用 \(.applicationName) 启动投屏",
                "\(.applicationName) 开始投屏"
            ],
            shortTitle: "启动投屏",
            systemImageName: "play.rectangle.on.rectangle"
        )
        AppShortcut(
            intent: StopProjectionIntent(),
            phrases: [
                "用 \(.applicationName) 停止投屏",
                "\(.applicationName) 结束投屏"
            ],
            shortTitle: "停止投屏",
            systemImageName: "stop.rectangle"
        )
    }
}
