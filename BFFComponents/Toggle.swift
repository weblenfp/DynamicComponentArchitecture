//
//  Toggle.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct Toggle: Decodable {
    let items: [Component]?
    let component: String?
    let label: String?
    let backgroundColor: String?
    var isSelected: Bool?
    let isHidden: Bool?
}
