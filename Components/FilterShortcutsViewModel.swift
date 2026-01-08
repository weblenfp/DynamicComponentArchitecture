//
//  FilterShortcutsViewModel.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

class FilterShortcutsViewModel: ObservableObject {
    @Published var items: [Component]

    init(shortcuts: FilterShortcuts) {
        self.items = shortcuts.items ?? []
    }
}
