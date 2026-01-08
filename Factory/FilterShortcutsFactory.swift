//
//  FilterShortcutsFactory.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

class FilterShortcutsFactory {
    static func createFilterShortcuts(for shortcuts: FilterShortcuts) -> some View {
        FilterShortcutsView(viewModel: FilterShortcutsViewModel(shortcuts: shortcuts))
    }
}
