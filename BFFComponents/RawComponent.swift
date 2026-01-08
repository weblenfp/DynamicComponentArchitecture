//
//  RawComponent.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct RawComponent: Decodable {
    let items: [Component]?
    let component: String?
    let type: String?
    let code: String?
    let value: String?
    let groupLabel: String?
    let isSelected: Bool?
    let isRequired: Bool?
    let isSearchable: Bool?
    let color: String?
    let icon: String?
    let disabled: Bool?
}
