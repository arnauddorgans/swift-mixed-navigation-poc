//
//  MixedNavigationStackFeature.swift
//  MixedNavigationPoC
//
//  Created by George Kaimakas on 29/10/25.
//

import ComposableArchitecture
import Foundation
import SwiftUI

@Reducer
struct MixedNavigationStackFeature {
    @ObservableState
    struct State {
        var root: ComposableFeature.State
        var path: StackState<Path.State>
        
        init() {
            self.root = ComposableFeature.State()
            self.path = .init()
        }
    }
    
    enum Action: ComposableArchitecture.ViewAction {
        case root(ComposableFeature.Action)
        case path(StackActionOf<Path>)
        case view(ViewAction)
    }
    
    @CasePathable
    enum ViewAction {
        case bridge(BridgeAction)
    }
    
    @CasePathable
    enum BridgeAction {
        case push(Path.Key)
    }
    
    var body: some Reducer<State, Action> {
        Scope(state: \.root, action: \.root) {
            ComposableFeature()
        }
        
        Reduce(core)
            .forEach(\.path, action: \.path)
            ._printChanges()
    }
    
    func core(
        state: inout State,
        action: Action
    ) -> Effect<Action> {
        switch action {
        case let .root(.delegate(delegate)):
            return rootDelegate(&state, action: delegate)
            
        case .root:
            break
            
        case let .path(.element(id, action: .composableFeature(.delegate(delegate)))):
            return composableFeatureDelegate(&state, id: id, action: delegate)
            
        case .path:
            break
            
        case let .view(action):
            return viewAction(&state, action: action)
        }
        
        return .none
    }
    
    func rootDelegate(
        _ state: inout State,
        action: ComposableFeature.Delegate
    ) -> Effect<Action> {
        switch action {
        case .tappedOnComposableFeature:
            state.path.append(.composableFeature(.init()))
            
        case .tappedOnLegacyFeature:
            state.path.append(.legacyFeature(.init()))
        }
        return .none
    }
    
    func composableFeatureDelegate(
        _ state: inout State,
        id: StackElementID,
        action: ComposableFeature.Delegate
    ) -> Effect<Action> {
        switch action {
        case .tappedOnComposableFeature:
            state.path.append(.composableFeature(.init()))
            
        case .tappedOnLegacyFeature:
            state.path.append(.legacyFeature(.init()))
        }
        return .none
    }
    
    func viewAction(
        _ state: inout State,
        action: ViewAction
    ) -> Effect<Action> {
        switch action {
        case let .bridge(action):
            return bridge(&state, action: action)
        }
        
        return .none
    }
    
    func bridge(
        _ state: inout State,
        action: BridgeAction
    ) -> Effect<Action> {
        switch action {
        case let .push(.composableFeature(id)):
            state.path.append(.composableFeature(.init(id: id)))
        case let .push(.legacyFeature(id)):
            state.path.append(.legacyFeature(id))
        }
        return .none
    }

}

extension MixedNavigationStackFeature {
    @Reducer
    enum Path {
        case composableFeature(ComposableFeature)
        @ReducerCaseIgnored
        case legacyFeature(UUID)
    }
}

extension MixedNavigationStackFeature.Path {
    enum Key {
        case composableFeature(id: UUID)
        case legacyFeature(id: UUID)
    }
}

@ViewAction(for: MixedNavigationStackFeature.self)
struct MixedNavigationStackView: View {
    @Bindable
    var store: StoreOf<MixedNavigationStackFeature>
    
    var body: some View {
        NavigationStack(path: $store.scope(state: \.path, action: \.path)) {
            root
                .navigationTitle("Root")
        } destination: { store in
            destination(store)
        }
    }
    
    @ViewBuilder
    var root: some View {
        ComposableFeatureView(store.scope(state: \.root, action: \.root))
    }
    
    init() {
        self.store = .init(
            initialState: MixedNavigationStackFeature.State(),
            reducer: { MixedNavigationStackFeature() }
        )
    }
    
    @ViewBuilder
    func destination(
        _ store: StoreOf<MixedNavigationStackFeature.Path>
    ) -> some View {
        switch store.case {
        case let .composableFeature(store):
            ComposableFeatureView(store)
                .navigationTitle("TCA Feature")
            
        case let .legacyFeature(id):
            LegacyFeatureView(.init(id: id))
                .mixedNavigationBridge { action in
                    send(.bridge(action))
                }
                .navigationTitle("Legacy Feature")
        }
    }
}
