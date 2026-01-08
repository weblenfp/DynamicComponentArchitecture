//
//  ComponentFactory.swift
//  DynamicComponentArchitecture
//
//  Created by Weblen Pimentel on 07/01/26.
//

import Combine
import SwiftUI

class ComponentFactory {
    static func listView(for components: [Component]) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            ForEach(Array(components.enumerated()), id: \ .offset) { index, component in
                createComponentView(for: component)
            }
        }
    }
    
    private static func createComponentView(for component: Component) -> some View {
        switch component {
        case .button(let button):
            return AnyView(ButtonFactory.createButton(for: button, visibilityState: .init(isHidden: .init(false), isCollapsed: .init(true))))
        case .toggle(let toggle):
            return AnyView(ToggleFactory.createCheckbox(for: toggle, visibilityState: .init(isHidden: .init(false), isCollapsed: .init(true))))
        case .toggleGroup(let group):
            return AnyView(ToggleGroupFactory.createToggleGroup(for: group))
        case .dropdown(let dropdown):
            return AnyView(DropdownFactory.createDropdown(for: dropdown, visibilityState: .init(isHidden: .init(false), isCollapsed: .init(true))))
        case .title(let title):
            return AnyView(TitleFactory.createTitle(for: title))
        case .filterShortcuts(let shortcuts):
            return AnyView(FilterShortcutsFactory.createFilterShortcuts(for: shortcuts))
        case .chip(let chip):
            return AnyView(ChipFactory.createChipView(for: chip))
        case .unknown(_):
            return AnyView(Text("Unknown Component"))
        }
    }
}
