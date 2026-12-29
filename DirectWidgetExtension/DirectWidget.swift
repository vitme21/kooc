import WidgetKit
import SwiftUI
import AppIntents

// 可选目标：名称 / 跳转链接 / 图标符号 / 底色。想加 App 就在这里加一行
enum AppChoice: String, AppEnum {
    case none, workout, lunch, usage, goutou, wechat, alipay, xiaohongshu, settings, wallet, translate, music

    static var typeDisplayRepresentation: TypeDisplayRepresentation = "目标"
    static var caseDisplayRepresentations: [AppChoice: DisplayRepresentation] = [
        .none: "空",
        .workout: "训练计划",
        .lunch: "中午吃什么",
        .usage: "用量与账单",
        .goutou: "狗头军师",
        .wechat: "微信",
        .alipay: "支付宝",
        .xiaohongshu: "小红书",
        .settings: "设置",
        .wallet: "钱包",
        .translate: "翻译",
        .music: "音乐",
    ]

    var url: URL? {
        switch self {
        case .none: return nil
        case .workout: return URL(string: "hatch://space/xun-lian-ji-hua")
        case .lunch: return URL(string: "hatch://space/zhong-wu-chi-shen-me")
        case .usage: return URL(string: "hatch://space/yong-liang-yu-zhang-dan")
        case .goutou: return URL(string: "hatch://space/gou-tou-jun-shi")
        case .wechat: return URL(string: "weixin://")
        case .alipay: return URL(string: "alipays://")
        case .xiaohongshu: return URL(string: "xhsdiscover://")
        case .settings: return URL(string: "App-Prefs:")
        case .wallet: return URL(string: "shoebox://")
        case .translate: return URL(string: "translate://")
        case .music: return URL(string: "music://")
        }
    }

    var symbol: String {
        switch self {
        case .none: return "plus"
        case .workout: return "dumbbell.fill"
        case .lunch: return "fork.knife"
        case .usage: return "chart.bar.fill"
        case .goutou: return "heart.fill"
        case .wechat: return "message.fill"
        case .alipay: return "yensign.circle.fill"
        case .xiaohongshu: return "book.fill"
        case .settings: return "gearshape.fill"
        case .wallet: return "wallet.pass.fill"
        case .translate: return "character.bubble.fill"
        case .music: return "music.note"
        }
    }

    var color: Color {
        switch self {
        case .none: return .gray.opacity(0.3)
        case .workout: return .orange
        case .lunch: return .green
        case .usage: return .blue
        case .goutou: return .pink
        case .wechat: return Color(red: 0.03, green: 0.76, blue: 0.35)
        case .alipay: return Color(red: 0.09, green: 0.47, blue: 1.0)
        case .xiaohongshu: return Color(red: 1.0, green: 0.14, blue: 0.26)
        case .settings: return .gray
        case .wallet: return .black
        case .translate: return .cyan
        case .music: return .red
        }
    }

    var label: String {
        switch self {
        case .none: return ""
        case .workout: return "训练"
        case .lunch: return "午饭"
        case .usage: return "用量"
        case .goutou: return "军师"
        case .wechat: return "微信"
        case .alipay: return "支付宝"
        case .xiaohongshu: return "小红书"
        case .settings: return "设置"
        case .wallet: return "钱包"
        case .translate: return "翻译"
        case .music: return "音乐"
        }
    }
}

struct GridConfigurationIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource = "九宫格直达"
    static var description = IntentDescription("每个格子选预置目标，或填自定义链接和名字，点一下直接打开")

    @Parameter(title: "第1格", default: .workout) var slot1: AppChoice
    @Parameter(title: "第1格自定义链接（填了优先）", default: "") var url1: String
    @Parameter(title: "第1格自定义名字", default: "") var name1: String
    @Parameter(title: "第2格", default: .lunch) var slot2: AppChoice
    @Parameter(title: "第2格自定义链接（填了优先）", default: "") var url2: String
    @Parameter(title: "第2格自定义名字", default: "") var name2: String
    @Parameter(title: "第3格", default: .usage) var slot3: AppChoice
    @Parameter(title: "第3格自定义链接（填了优先）", default: "") var url3: String
    @Parameter(title: "第3格自定义名字", default: "") var name3: String
    @Parameter(title: "第4格", default: .goutou) var slot4: AppChoice
    @Parameter(title: "第4格自定义链接（填了优先）", default: "") var url4: String
    @Parameter(title: "第4格自定义名字", default: "") var name4: String
    @Parameter(title: "第5格", default: .wechat) var slot5: AppChoice
    @Parameter(title: "第5格自定义链接（填了优先）", default: "") var url5: String
    @Parameter(title: "第5格自定义名字", default: "") var name5: String
    @Parameter(title: "第6格", default: .alipay) var slot6: AppChoice
    @Parameter(title: "第6格自定义链接（填了优先）", default: "") var url6: String
    @Parameter(title: "第6格自定义名字", default: "") var name6: String
    @Parameter(title: "第7格", default: .xiaohongshu) var slot7: AppChoice
    @Parameter(title: "第7格自定义链接（填了优先）", default: "") var url7: String
    @Parameter(title: "第7格自定义名字", default: "") var name7: String
    @Parameter(title: "第8格", default: .settings) var slot8: AppChoice
    @Parameter(title: "第8格自定义链接（填了优先）", default: "") var url8: String
    @Parameter(title: "第8格自定义名字", default: "") var name8: String
    @Parameter(title: "第9格", default: .wallet) var slot9: AppChoice
    @Parameter(title: "第9格自定义链接（填了优先）", default: "") var url9: String
    @Parameter(title: "第9格自定义名字", default: "") var name9: String

    var slots: [ResolvedSlot] {
        let choices = [slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9]
        let urls = [url1, url2, url3, url4, url5, url6, url7, url8, url9]
        let names = [name1, name2, name3, name4, name5, name6, name7, name8, name9]
        return zip(choices, zip(urls, names)).map { choice, pair in
            let customURL = pair.0.trimmingCharacters(in: .whitespaces)
            let customName = pair.1.trimmingCharacters(in: .whitespaces)
            return ResolvedSlot(
                choice: choice,
                url: customURL.isEmpty ? choice.url : URL(string: customURL),
                label: customName.isEmpty ? choice.label : customName
            )
        }
    }
}

struct ResolvedSlot {
    let choice: AppChoice
    let url: URL?
    let label: String
}

struct GridEntry: TimelineEntry {
    let date: Date
    let slots: [ResolvedSlot]
}

struct GridProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> GridEntry {
        GridEntry(date: Date(), slots: GridConfigurationIntent().slots)
    }
    func snapshot(for configuration: GridConfigurationIntent, in context: Context) async -> GridEntry {
        GridEntry(date: Date(), slots: configuration.slots)
    }
    func timeline(for configuration: GridConfigurationIntent, in context: Context) async -> Timeline<GridEntry> {
        Timeline(entries: [GridEntry(date: Date(), slots: configuration.slots)], policy: .never)
    }
}

struct CellView: View {
    let slot: ResolvedSlot
    var choice: AppChoice { slot.choice }

    var body: some View {
        if let url = slot.url {
            Button(intent: OpenURLIntent(url)) { tile }
                .buttonStyle(.plain)
        } else {
            tile.opacity(0.4)
        }
    }

    var tile: some View {
        VStack(spacing: 4) {
            Image(systemName: choice.symbol)
                .font(.title2)
                .foregroundStyle(.white)
            if !slot.label.isEmpty {
                Text(slot.label)
                    .font(.caption2)
                    .foregroundStyle(.white)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(choice.color, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

struct GridWidgetEntryView: View {
    var entry: GridProvider.Entry
    @Environment(\.widgetFamily) var family

    var body: some View {
        let columns = family == .systemMedium ? 4 : 3
        let count = family == .systemMedium ? 8 : 9
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: columns), spacing: 10) {
            ForEach(Array(entry.slots.prefix(count).enumerated()), id: \.offset) { _, choice in
                CellView(slot: choice)
                    .aspectRatio(1, contentMode: .fit)
            }
        }
        .containerBackground(.background, for: .widget)
    }
}

struct DirectWidget: Widget {
    let kind: String = "DirectWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: GridConfigurationIntent.self, provider: GridProvider()) { entry in
            GridWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("九宫格直达")
        .description("每个格子点一下直接打开，长按编辑换目标")
        .supportedFamilies([.systemMedium, .systemLarge])
    }
}

@main
struct DirectWidgetBundle: WidgetBundle {
    var body: some Widget {
        DirectWidget()
    }
}
