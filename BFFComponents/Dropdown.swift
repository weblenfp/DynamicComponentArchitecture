//
//  Dropdown.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct Dropdown: Decodable {
    let items: [Component]?
    let component: String?
    let type: String?
    let value: String?
    let isSelected: Bool?
    let isSearchable: Bool?
    let backgroundColor: String?
}
