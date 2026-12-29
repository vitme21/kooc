import Foundation
import SwiftUI

struct SlotData: Codable, Identifiable {
    var id: Int
    var name: String
    var url: String
    var symbol: String
    var colorHex: String
}

enum SlotStore {
    static let suite = "group.com.mike.directwidget"
    static let key = "slots"
    static var defaults: [SlotData] = [
        .init(id: 0, name: "训练", url: "hatch://space/xun-lian-ji-hua", symbol: "dumbbell.fill", colorHex: "FF9500"),
        .init(id: 1, name: "午饭", url: "hatch://space/zhong-wu-chi-shen-me", symbol: "fork.knife", colorHex: "34C759"),
        .init(id: 2, name: "用量", url: "hatch://space/yong-liang-yu-zhang-dan", symbol: "chart.bar.fill", colorHex: "007AFF"),
        .init(id: 3, name: "军师", url: "hatch://space/gou-tou-jun-shi", symbol: "heart.fill", colorHex: "FF2D55"),
        .init(id: 4, name: "微信", url: "weixin://", symbol: "message.fill", colorHex: "07C160"),
        .init(id: 5, name: "支付宝", url: "alipays://", symbol: "yensign.circle.fill", colorHex: "1677FF"),
        .init(id: 6, name: "小红书", url: "xhsdiscover://", symbol: "book.fill", colorHex: "FF2442"),
        .init(id: 7, name: "设置", url: "App-Prefs:", symbol: "gearshape.fill", colorHex: "8E8E93"),
        .init(id: 8, name: "钱包", url: "shoebox://", symbol: "wallet.pass.fill", colorHex: "000000"),
    ]
    static func load() -> [SlotData] {
        guard let data = UserDefaults(suiteName: suite)?.data(forKey: key),
              let slots = try? JSONDecoder().decode([SlotData].self, from: data), slots.count == 9 else { return defaults }
        return slots
    }
    static func save(_ slots: [SlotData]) {
        if let data = try? JSONEncoder().encode(slots) {
            UserDefaults(suiteName: suite)?.set(data, forKey: key)
        }
    }
}

extension Color {
    init(hex: String) {
        var v: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&v)
        self.init(red: Double((v >> 16) & 0xFF) / 255, green: Double((v >> 8) & 0xFF) / 255, blue: Double(v & 0xFF) / 255)
    }
}
