//
//  SalesNetworkProtocol.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

protocol SalesNetworkProtocol {
    func fetchSalesData(completion: @escaping (Result<Data, Error>) -> Void)
}
