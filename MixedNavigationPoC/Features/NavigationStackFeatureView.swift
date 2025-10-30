//
//  MixedNavigationStackView.swift
//  MixedNavigationPoC
//
//  Created by Arnaud Dorgans on 30/10/2025.
//

import SwiftUI
import ComposableArchitecture

struct NavigationStackFeatureView: View {
    @Perception.Bindable var store: StoreOf<NavigationStackFeature>
    
    var body: some View {
        WithPerceptionTracking {
            NavigationStack(path: $store.scope(state: \.path, action: \.path)) {
                TCAFeatureView(store: store.scope(state: \.root, action: \.root))
            } destination: { store in
                switch store.case {
                case let .composable(store):
                    TCAFeatureView(store: store)
                case let .legacy(store):
                    LegacyView(store: store)
                }
            }
        }
    }
}
