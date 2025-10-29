//
//  Environment.swift
//  MixedNavigationPoC
//
//  Created by George Kaimakas on 29/10/25.
//

import Foundation
import SwiftUI

extension EnvironmentValues {
    @Entry var mixedNavigationStackBridge: (MixedNavigationStackFeature.BridgeAction) -> Void = { _ in }
}

extension View {
    func mixedNavigationBridge(
        _ action: @escaping (MixedNavigationStackFeature.BridgeAction) -> Void
    ) -> some View {
        environment(\.mixedNavigationStackBridge, action)
    }
}
