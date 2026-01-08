//
//  ToggleFactory.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

class ToggleFactory {
    static func createCheckbox(for checkbox: Toggle, visibilityState: SubjectValue) -> some View {
        VStack {
            ToggleView(component: checkbox, visibilityState: visibilityState)
        }
    }
}
