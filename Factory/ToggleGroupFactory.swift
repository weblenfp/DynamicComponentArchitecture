//
//  ToggleGroupFactory.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

class ToggleGroupFactory {
    static func createToggleGroup(for group: ToggleGroup) -> some View {
        let viewModel = ToggleGroupViewModel(group: group)
        return ToggleGroupView(viewModel: viewModel)
    }
}
