//
//  TittleFactory.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import SwiftUI

class TitleFactory {
    static func createTitle(for title: Title) -> some View {
        VStack {
            TitleView(component: title)
        }
    }
}
