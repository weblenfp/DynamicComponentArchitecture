//
//  SalesViewModel.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation
import SwiftUI

class SalesViewModel: ObservableObject {
    @Published var sales: SalesResponse<Component>?
    @Published var errorMessage: String?

    private let networkService: SalesNetworkProtocol

    init(networkService: SalesNetworkProtocol) {
        self.networkService = networkService
    }

    func loadSales() {
        networkService.fetchSalesData { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let data):
                    self?.sales = try? SalesResponse<Component>.decode(from: data)
                case .failure(let error):
                    self?.errorMessage = "Error loading JSON: \(error.localizedDescription)"
                }
            }
        }
    }
}
