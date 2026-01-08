//
//  Title.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct Title: Decodable {
    let items: [Component]?
    let component: String?
    let backgroundColor: String?
    let fontColor: String?
    let text: String?
}
