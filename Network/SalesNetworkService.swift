//
//  SalesNetworkService.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

class SalesNetworkService: SalesNetworkProtocol {
    func fetchSalesData(completion: @escaping (Result<Data, Error>) -> Void) {
        guard let url = Bundle.main.url(forResource: "bffsales", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            completion(.failure(NSError(domain: "SalesNetworkService", code: 404, userInfo: [NSLocalizedDescriptionKey: "JSON file not found or invalid."])));
            return
        }
        do {
            let data = try Data(contentsOf: url)
            _ = try JSONDecoder().decode(SalesResponse<Component>.self, from: data)
        } catch {
            print("Error loading JSON: \(error)")
        }
        completion(.success(data))
    }
}
