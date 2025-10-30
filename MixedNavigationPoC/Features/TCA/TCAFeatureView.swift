//
//  TCAFeatureView.swift
//  MixedNavigationPoC
//
//  Created by Arnaud Dorgans on 30/10/2025.
//

import ComposableArchitecture
import Foundation
import SwiftUI

@ViewAction(for: TCAFeature.self)
struct TCAFeatureView: View {
    let store: StoreOf<TCAFeature>
    
    var body: some View {
        WithPerceptionTracking {
            VStack {
                Text("TCA Feature")
                    .font(.largeTitle)
                Text("\(store.uuid.uuidString)")
                    .font(.body)
            }
            .frame(maxHeight: .infinity)
            .safeAreaInset(edge: .bottom) {
                VStack {
                    Button {
                        send(.showTCAFeatureButtonTapped)
                    } label: {
                        Text("Show TCA Feature")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    
                    Button {
                        send(.showLegacyFeatureButtonTapped)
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
}
