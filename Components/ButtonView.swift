//
//  ButtonView.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Combine
import SwiftUI

struct ButtonView: UIViewRepresentable {
    let component: Button
    let visibilityState: SubjectValue?

    func makeUIView(context: Context) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(component.label ?? "", for: .normal)
        button.backgroundColor = UIColor(component.backgroundColor ?? "")
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.addTarget(context.coordinator, action: #selector(Coordinator.handleTap), for: .touchUpInside)
        button.isHidden = component.isHidden ?? false
        return button
    }

    func updateUIView(_ uiView: UIButton, context: Context) {
        uiView.isHidden = visibilityState?.isHidden.value ?? false
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(visibilityState: visibilityState)
    }

    class Coordinator {
        let visibilityState: SubjectValue?

        init(visibilityState: SubjectValue?) {
            self.visibilityState = visibilityState
        }

        @objc func handleTap() {
            visibilityState?.action.send()
        }
    }
}
