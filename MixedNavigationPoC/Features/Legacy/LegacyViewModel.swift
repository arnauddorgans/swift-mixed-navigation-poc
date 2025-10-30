//
//  LegacyFeature.swift
//  MixedNavigationPoC
//
//  Created by George Kaimakas on 29/10/25.
//

import Foundation
import Combine

@MainActor
final class LegacyViewModel: ObservableObject {
    @Published var id: UUID
    
    init(id: UUID) {
        self.id = id
    }
}
