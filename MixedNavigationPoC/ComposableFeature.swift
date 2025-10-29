//
//  ComposableFeature.swift
//  MixedNavigationPoC
//
//  Created by George Kaimakas on 29/10/25.
//

import ComposableArchitecture
import Foundation
import SwiftUI

@Reducer
struct ComposableFeature {
    @ObservableState
    struct State: Equatable {
        let id: UUID
        
        init(id: UUID = UUID()) {
            self.id = id
        }
    }
    
    enum Action: ComposableArchitecture.ViewAction {
        case view(ViewAction)
        case delegate(Delegate)
    }
    
    @CasePathable
    enum ViewAction {
        case tappedOnComposableFeature
        case tappedOnLegacyFeature
    }
    
    @CasePathable
    enum Delegate {
        case tappedOnComposableFeature
        case tappedOnLegacyFeature
    }
    
    var body: some Reducer<State, Action> {
        Reduce(core)
    }
    
    init() {}
    
    func core(
        state: inout State,
        action: Action
    ) -> Effect<Action> {
        switch action {
        case let .view(action):
            return viewAction(&state, action: action)
            
        case .delegate:
            break
        }
        return .none
    }
    
    func viewAction(
        _ state: inout State,
        action: ViewAction
    ) -> Effect<Action> {
        switch action {
        case .tappedOnComposableFeature:
            return .send(.delegate(.tappedOnComposableFeature))
        case .tappedOnLegacyFeature:
            return .send(.delegate(.tappedOnLegacyFeature))
        }
    }
}

@ViewAction(for: ComposableFeature.self)
struct ComposableFeatureView: View {
    var store: StoreOf<ComposableFeature>
    
    var body: some View {
        VStack {
            Text("TCA Feature")
                .font(.largeTitle)
            Text("\(store.state.id.uuidString)")
                .font(.body)
        }
        .frame(maxHeight: .infinity)
        .safeAreaInset(edge: .bottom) {
            VStack {
                Button {
                    send(.tappedOnComposableFeature)
                } label: {
                    Text("Show TCA Feature")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                
                Button {
                    send(.tappedOnLegacyFeature)
                } label: {
                    Text("Show Legacy Feature")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
    
    init(_ store: StoreOf<ComposableFeature>) {
        self.store = store
    }
}
