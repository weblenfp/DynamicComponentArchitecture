//
//  ToggleGroup.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct ToggleGroup: Decodable {
    let items: [Component]?
    let component: String?
    let type: String?
    let groupLabel: String?
    let code: String?
}
