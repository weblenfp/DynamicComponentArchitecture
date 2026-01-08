//
//  ButtonFactory.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

class ButtonFactory {
    static func createButton(for button: Button, visibilityState: SubjectValue) -> some View {
        VStack {
            ButtonView(component: button, visibilityState: visibilityState)
        }
    }
}
