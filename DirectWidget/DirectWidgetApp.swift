import SwiftUI

@main
struct DirectWidgetApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 12) {
                Text("直达小组件")
                    .font(.title2.bold())
                Text("长按桌面添加「训练计划直达」小组件，点一下直接进 Muse 训练计划空间。")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}
