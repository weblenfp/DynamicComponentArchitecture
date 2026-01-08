//
//  DropdownGroup.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct DropdownGroup: Decodable {
    let items: [Component]?
    let component: String?
    let groupLabel: String?
}
