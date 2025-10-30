//
//  ComposableFeature.swift
//  MixedNavigationPoC
//
//  Created by George Kaimakas on 29/10/25.
//

import ComposableArchitecture
import Foundation

@Reducer
struct TCAFeature {
    @ObservableState
    struct State: Equatable {
        let uuid: UUID
    }
    
    enum Action: ViewAction {
        case view(View)
        case routing(Routing)
        
        enum View {
            case showTCAFeatureButtonTapped
            case showLegacyFeatureButtonTapped
        }
        
        enum Routing {
            case routeToComposable(id: UUID)
            case routeToLegacy(id: UUID)
        }
    }
    
    @Dependency(\.uuid) private var uuid

    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .view(.showTCAFeatureButtonTapped):
                return .send(.routing(.routeToComposable(id: uuid())))
            case .view(.showLegacyFeatureButtonTapped):
                return .send(.routing(.routeToLegacy(id: uuid())))
            case .routing:
                return .none
            }
        }
    }
}
