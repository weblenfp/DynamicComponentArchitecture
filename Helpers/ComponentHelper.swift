//
//  ComponentHelper.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct ComponentHelper {
    static func dynamicPropertiesWithItems(of component: Component) -> [(String, String)] {
        let mirror = Mirror(reflecting: component)
        var properties: [(String, String)] = []

        for child in mirror.children {
            if let label = child.label, label != "items" {
                let value = unwrapOptional(child.value)
                properties.append((label, value))
            }
        }

        return properties
    }

    static func unwrapOptional(_ value: Any) -> String {
        let mirror = Mirror(reflecting: value)
        if mirror.displayStyle == .optional, let firstChild = mirror.children.first {
            return unwrapOptional(firstChild.value)
        }
        return String(describing: value)
    }
}
