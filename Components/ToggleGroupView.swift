//
//  ToggleGroupView.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

struct ToggleGroupView: View {
    @ObservedObject var viewModel: ToggleGroupViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            SwiftUI.Toggle("Toggle 1", isOn: $viewModel.toggle1)
            SwiftUI.Toggle("Toggle 2", isOn: $viewModel.toggle2)
        }
    }
}
