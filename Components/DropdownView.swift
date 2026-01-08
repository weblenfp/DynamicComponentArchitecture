//
//  DropdownView.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Combine
import SwiftUI
import UIKit

struct DropdownView: UIViewRepresentable {
    let component: Dropdown
    let visibilityState: SubjectValue?

    func makeUIView(context: Context) -> UIPickerView {
        let picker = UIPickerView()
        picker.backgroundColor = UIColor(named: component.backgroundColor ?? Color.green.description)
        picker.isHidden = visibilityState?.isHidden.value ?? false
        return picker
    }

    func updateUIView(_ uiView: UIPickerView, context: Context) {
        uiView.isHidden = visibilityState?.isHidden.value ?? false
    }
}
