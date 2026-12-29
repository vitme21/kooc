import WidgetKit
import SwiftUI

struct GridEntry: TimelineEntry {
    let date: Date
    let slots: [SlotData]
}

struct GridProvider: TimelineProvider {
    func placeholder(in context: Context) -> GridEntry { GridEntry(date: Date(), slots: SlotStore.load()) }
    func getSnapshot(in context: Context, completion: @escaping (GridEntry) -> Void) {
        completion(GridEntry(date: Date(), slots: SlotStore.load()))
    }
    func getTimeline(in context: Context, completion: @escaping (Timeline<GridEntry>) -> Void) {
        completion(Timeline(entries: [GridEntry(date: Date(), slots: SlotStore.load())], policy: .never))
    }
}

struct CellView: View {
    let slot: SlotData
    var body: some View {
        if let url = URL(string: slot.url.trimmingCharacters(in: .whitespaces)), !slot.url.isEmpty {
            Link(destination: url) { tile }
        } else {
            tile.opacity(0.4)
        }
    }
    var tile: some View {
        ZStack {
            Circle().fill(Color(hex: slot.colorHex))
            Image(systemName: slot.symbol)
                .font(.system(size: 26, weight: .semibold))
                .foregroundStyle(.white)
        }
        .padding(6)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct GridWidgetEntryView: View {
    var entry: GridProvider.Entry
    @Environment(\.widgetFamily) var family
    var body: some View {
        let columns = family == .systemMedium ? 4 : 3
        let count = family == .systemMedium ? 8 : 9
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: columns), spacing: 6) {
            ForEach(Array(entry.slots.prefix(count))) { slot in
                CellView(slot: slot).aspectRatio(1, contentMode: .fit)
            }
        }
        .padding(10)
        .containerBackground(.ultraThinMaterial, for: .widget)
    }
}

struct DirectWidget: Widget {
    let kind: String = "DirectWidget"
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: GridProvider()) { entry in
            GridWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("九宫格直达")
        .description("在 App 里设置好，点格子直接打开")
        .supportedFamilies([.systemMedium, .systemLarge])
    }
}

@main
struct DirectWidgetBundle: WidgetBundle {
    var body: some Widget { DirectWidget() }
}
