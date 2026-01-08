//
//  FilterShortcuts.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct FilterShortcuts: Decodable {
    let items: [Component]?
    let code: String?
    let isMultiSelect: Bool?
}
