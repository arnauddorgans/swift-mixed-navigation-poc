//
//  LegacyView.swift
//  MixedNavigationPoC
//
//  Created by Arnaud Dorgans on 30/10/2025.
//

import Combine
import Foundation
import SwiftUI
import ComposableArchitecture

@Reducer
struct LegacyFeature {
    @ObservableState
    struct State: Equatable {
        let uuid: UUID
    }
    
    enum Action {
        case routing(Routing)
        
        enum Routing {
            case routeToComposable(id: UUID)
            case routeToLegacy(id: UUID)
        }
    }
}

struct LegacyView: View {
    @StateObject var viewModel: LegacyViewModel
    let store: StoreOf<LegacyFeature>
    
    init(store: StoreOf<LegacyFeature>) {
        self._viewModel = .init(wrappedValue: .init(id: store.uuid))
        self.store = store
    }
    
    var body: some View {
        VStack {
            Text("Legacy Feature")
                .font(.largeTitle)
            Text("\(viewModel.id.uuidString)")
                .font(.body)
        }
        .frame(maxHeight: .infinity)
        .safeAreaInset(edge: .bottom) {
            VStack {
                Button {
                    store.send(.routing(.routeToComposable(id: UUID())))
                } label: {
                    Text("Show TCA Feature")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                
                Button {
                    store.send(.routing(.routeToLegacy(id: UUID())))
                } label: {
                    Text("Show Legacy Feature")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
}
