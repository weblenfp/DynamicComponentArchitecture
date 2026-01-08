//
//  Button.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct Button: Decodable {
    let items: [Component]?
    let isHidden: Bool?
    let backgroundColor: String?
    var label: String?
}
