//
//  Chip.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct Chip: Decodable {
    let items: [Component]?
    let code: String
    let description: String
    let isDefault: Bool
}
