//
//  DropdownFactory.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

struct DropdownValue {
    let items: [String]
    @Binding var selectedItem: String?
}

class DropdownFactory {
    static func createDropdown(for dropdown: Dropdown, visibilityState: SubjectValue) -> some View {
        VStack {
            DropdownView(component: dropdown, visibilityState: visibilityState)
        }
    }
}
