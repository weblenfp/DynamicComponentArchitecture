//
//  FilterShortcutsView.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

struct FilterShortcutsView: View {
    @ObservedObject var viewModel: FilterShortcutsViewModel

    var body: some View {
        HStack(spacing: 8) {
            ForEach(Array(viewModel.items.enumerated()), id: \.offset) { index, item in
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
