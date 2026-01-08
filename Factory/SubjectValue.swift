//
//  SubjectValue.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Combine

struct SubjectValue {
    let isHidden: CurrentValueSubject<Bool, Never>
    let isCollapsed: CurrentValueSubject<Bool, Never>
    let action: PassthroughSubject<Void, Never> = PassthroughSubject()
}
