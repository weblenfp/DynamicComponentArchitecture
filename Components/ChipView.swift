//
//  ChipView.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

struct ChipView: View {
    let chip: Chip

    var body: some View {
        SwiftUI.Button(action: {
        }) {
            Text(chip.description)
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(16)
        }
    }
}
