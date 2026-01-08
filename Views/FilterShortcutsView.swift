import SwiftUI

struct FilterShortcutsView: View {
    let shortcuts: FilterShortcuts

    var body: some View {
        HStack(spacing: 8) {
            ForEach(shortcuts.items, id: \ .id) { item in
                switch item {
                case .chip(let chip):
                    ChipView(chip: chip)
                default:
                    EmptyView()
                }
            }
        }
    }
}