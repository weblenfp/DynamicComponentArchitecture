//
//  ComponentExtension.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

extension Component {
    func extractItems() -> [Component]? {
        switch self {
        case .button(let value): return value.items
        case .toggleGroup(let value): return value.items
        case .filterShortcuts(let value): return value.items
        case .unknown(let value): return value.items
        default: return nil
        }
    }
}
