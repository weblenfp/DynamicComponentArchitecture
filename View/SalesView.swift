//
//  SalesView.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

struct SalesView: View {
    @StateObject private var viewModel = SalesViewModel(networkService: SalesNetworkService())

    var body: some View {
        VStack {
            if let sales = viewModel.sales {
                ScrollView {
                    ComponentFactory.listView(for: sales.content.items)
                        .padding()
                }
            } else if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            } else {
                Text("Carregando...")
            }
        }
        .onAppear {
            viewModel.loadSales()
        }
        .navigationTitle("Dynamic Components")
    }
}

struct DynamicComponentsView_Previews: PreviewProvider {
    static var previews: some View {
        SalesView()
    }
}
