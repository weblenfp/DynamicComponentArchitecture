//
//  Component.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

enum Component: Decodable {
    case button(Button)
    case toggle(Toggle)
    case toggleGroup(ToggleGroup)
    case dropdown(Dropdown)
    case title(Title)
    case filterShortcuts(FilterShortcuts)
    case chip(Chip)
    case unknown(RawComponent)
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let resolvedType = (try container.decodeIfPresent(String.self, forKey: .component))?.lowercased()
        
        let typeMapper: [String: (Decoder) throws -> Component] = [
            "button": { .button(try Button(from: $0)) },
            "toggle": { .toggle(try Toggle(from: $0)) },
            "togglegroup": { .toggleGroup(try ToggleGroup(from: $0)) },
            "dropdown": { .dropdown(try Dropdown(from: $0)) },
            "title": { .title(try Title(from: $0)) },
            "filtershortcuts": { .filterShortcuts(try FilterShortcuts(from: $0)) },
            "chip": { .chip(try Chip(from: $0)) }
        ]
        
        self = try typeMapper[resolvedType ?? "", default: { .unknown(try RawComponent(from: $0)) }](decoder)
    }
    
    enum CodingKeys: String, CodingKey {
        case component
    }
}
