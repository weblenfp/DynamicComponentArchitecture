//
//  TittleView.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

struct TitleView: UIViewRepresentable {
    let component: Title

    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.text = component.text
        label.textColor = .black // Customize as needed
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }

    func updateUIView(_ uiView: UILabel, context: Context) {
        uiView.text = component.text
    }
}
