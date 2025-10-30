//
//  MixedNavigationStackFeature.swift
//  MixedNavigationPoC
//
//  Created by George Kaimakas on 29/10/25.
//

import ComposableArchitecture
import Foundation

@Reducer
struct NavigationStackFeature {
    @ObservableState
    struct State: Equatable {
        fileprivate(set) var root: TCAFeature.State
        fileprivate(set) var path: StackState<Path.State> = .init()
    }
    
    enum Action {
        case root(TCAFeature.Action)
        case path(StackActionOf<Path>)
    }
        
    var body: some Reducer<State, Action> {
        Scope(state: \.root, action: \.root) {
            TCAFeature()
        }
        
        Reduce { state, action in
            switch action {
            case let .root(.routing(route)), let .path(.element(id: _, action: .composable(.routing(route)))):
                switch route {
                case let .routeToLegacy(id):
                    state.path.append(.legacy(.init(uuid: id)))
                case let .routeToComposable(id):
                    state.path.append(.composable(.init(uuid: id)))
                }
                return .none
            case let .path(.element(id: _, action: .legacy(.routing(route)))):
                switch route {
                case let .routeToLegacy(id):
                    state.path.append(.legacy(.init(uuid: id)))
                case let .routeToComposable(id):
                    state.path.append(.composable(.init(uuid: id)))
                }
                return .none
            case .root, .path:
                return .none
            }
        }
        .forEach(\.path, action: \.path)
    }
}
