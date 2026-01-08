//
//  DropdownItem.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct DropdownItem: Decodable {
    let component: String?
    let value: String?
    let isSelected: Bool?
    let icon: String?
}
