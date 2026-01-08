//
//  UIColor.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import UIKit

extension UIColor {
    convenience init?(_ name: String) {
        let colorNames: [String: UIColor] = [
            "red": .red,
            "blue": .blue,
            "green": .green,
            "yellow": .yellow,
            "black": .black,
            "white": .white,
            "gray": .gray,
            "orange": .orange,
            "purple": .purple,
            "brown": .brown
        ]

        guard let color = colorNames[name.lowercased()] else {
            return nil
        }

        self.init(cgColor: color.cgColor)
    }
}
