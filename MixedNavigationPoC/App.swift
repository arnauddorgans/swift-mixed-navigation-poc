//
//  MixedNavigationPoCApp.swift
//  MixedNavigationPoC
//
//  Created by George Kaimakas on 29/10/25.
//

import SwiftUI
import ComposableArchitecture

@Reducer
enum Path {
    case composable(TCAFeature)
    case legacy(LegacyFeature)
}

extension Path.State: Equatable { }

@main
struct MixedNavigationPoCApp: App {
    let store: StoreOf<NavigationStackFeature> = .init(
        initialState: .init(root: .init(uuid: UUID())),
        reducer: { NavigationStackFeature() }
    )
    
    var body: some Scene {
        WindowGroup {
            NavigationStackFeatureView(store: store)
        }
    }
}
