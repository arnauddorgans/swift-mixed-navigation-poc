//
//  LegacyFeature.swift
//  MixedNavigationPoC
//
//  Created by George Kaimakas on 29/10/25.
//

import Combine
import Foundation
import SwiftUI

@MainActor
final class LegacyFeature: ObservableObject {
    @Published var id: UUID
    
    init(id: UUID = UUID()) {
        self.id = id
    }
}

struct LegacyFeatureView: View {
    @Environment(\.mixedNavigationStackBridge) var navigationBridge
    
    @ObservedObject private var viewModel: LegacyFeature
    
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
                    navigationBridge(.push(.composableFeature(id: UUID())))
                } label: {
                    Text("Show TCA Feature")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                
                Button {
                    navigationBridge(.push(.legacyFeature(id: UUID())))
                } label: {
                    Text("Show Legacy Feature")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
    
    init(
        _ viewModel: LegacyFeature
    ) {
        self._viewModel = .init(wrappedValue: viewModel)
    }
}
