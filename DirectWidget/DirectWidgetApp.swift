import SwiftUI

@main
struct DirectWidgetApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 12) {
                Text("直达小组件")
                    .font(.title2.bold())
                Text("长按桌面添加「九宫格直达」小组件，点格子直接打开对应 App。长按小组件可编辑每个格子的目标。")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}
