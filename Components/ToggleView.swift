//
//  ToggleView.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Combine
import SwiftUI
import UIKit

struct ToggleView: UIViewRepresentable {
    let component: Toggle
    let visibilityState: SubjectValue?

    func makeUIView(context: Context) -> UISwitch {
        let toggle = UISwitch()
        toggle.title = component.label
        toggle.backgroundColor = UIColor(component.backgroundColor ?? "")
        toggle.isOn = component.isSelected ?? false
        toggle.addTarget(context.coordinator, action: #selector(Coordinator.toggleSwitch), for: .valueChanged)
        return toggle
    }

    func updateUIView(_ uiView: UISwitch, context: Context) {
        uiView.isOn = component.isSelected ?? false
        uiView.isHidden = visibilityState?.isHidden.value ?? false
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(component: component)
    }

    class Coordinator {
        var component: Toggle

        init(component: Toggle) {
            self.component = component
        }

        @objc func toggleSwitch(sender: UISwitch) {
            component.isSelected = sender.isOn
        }
    }
}
