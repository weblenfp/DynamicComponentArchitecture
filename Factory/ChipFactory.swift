//
//  ChipFactory.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Foundation

class ChipFactory {    
    static func createChipView(for chip: Chip) -> ChipView {
        return ChipView(chip: chip)
    }
}
