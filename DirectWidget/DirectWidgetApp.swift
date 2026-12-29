import SwiftUI
import WidgetKit

@main
struct DirectWidgetApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var slots = SlotStore.load()
    @State private var saved = false
    let symbols = ["dumbbell.fill","fork.knife","chart.bar.fill","heart.fill","message.fill","yensign.circle.fill","book.fill","gearshape.fill","wallet.pass.fill","music.note","camera.fill","cloud.sun.fill","envelope.fill","star.fill","moon.fill","wifi","bolt.fill","cart.fill","gamecontroller.fill","play.fill"]
    let colors = ["FF9500","34C759","007AFF","FF2D55","07C160","1677FF","FF2442","8E8E93","000000","AF52DE","5AC8FA","FFCC00"]

    var body: some View {
        NavigationStack {
            Form {
                Section("预览") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 3), spacing: 6) {
                        ForEach(slots) { slot in
                            ZStack {
                                Circle().fill(Color(hex: slot.colorHex))
                                Image(systemName: slot.symbol).font(.system(size: 24, weight: .semibold)).foregroundStyle(.white)
                            }.padding(6)
                        }
                    }
                    .padding(10)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
                }
                ForEach($slots) { $slot in
                    Section("第\(slot.id + 1)格") {
                        TextField("名字", text: $slot.name)
                        TextField("链接，如 weixin://", text: $slot.url)
                            .textInputAutocapitalization(.never).autocorrectionDisabled()
                        Picker("图标", selection: $slot.symbol) {
                            ForEach(symbols, id: \.self) { Image(systemName: $0).tag($0) }
                        }
                        Picker("颜色", selection: $slot.colorHex) {
                            ForEach(colors, id: \.self) { c in
                                HStack { Circle().fill(Color(hex: c)).frame(width: 18, height: 18); Text(c) }.tag(c)
                            }
                        }
                    }
                }
            }
            .navigationTitle("九宫格直达")
            .toolbar {
                Button("保存并刷新") {
                    SlotStore.save(slots)
                    WidgetCenter.shared.reloadAllTimelines()
                    saved = true
                }
            }
            .alert("已保存，桌面小组件会自动刷新", isPresented: $saved) { Button("好", role: .cancel) {} }
        }
    }
}
