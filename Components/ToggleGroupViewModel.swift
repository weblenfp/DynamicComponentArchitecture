//
//  ToggleGroupViewModel.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation
import SwiftUI

class ToggleGroupViewModel: ObservableObject {
    @Published var toggle1: Bool
    @Published var toggle2: Bool

    init(group: ToggleGroup) {
        guard let items = group.items, items.count >= 2 else {
            fatalError("ToggleGroup must contain at least two items.")
        }

        self.toggle1 = false
        self.toggle2 = false

        for (index, item) in items.enumerated() {
            switch item {
            case .toggle(let toggle):
                if index == 0, let isSelected = toggle.isSelected {
                    self.toggle1 = isSelected
                } else if index == 1, let isSelected = toggle.isSelected {
                    self.toggle2 = isSelected
                }
            default:
                continue
            }
        }
    }
}
