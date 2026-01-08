//
//  SalesResponse.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

struct SalesResponse<T: Decodable>: Decodable {
    let content: Content<T>

    struct Content<C: Decodable>: Decodable {
        let items: [C]
    }
}

extension SalesResponse where T: Decodable {
    static func decode(from data: Data) throws -> SalesResponse<T> {
        return try JSONDecoder().decode(SalesResponse<T>.self, from: data)
    }
}
