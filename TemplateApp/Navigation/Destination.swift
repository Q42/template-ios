//
//  Destination.swift
//  TemplateApp
//
//  Copyright © 2026 Q42. All rights reserved.
//

import SwiftUI

/// A screen that can be pushed onto any tab's navigation stack.
enum Destination: Hashable {
    case detail(id: String)
    case about
}

extension View {
    /// Registers the views for every ``Destination`` on the enclosing navigation stack.
    func appDestinations() -> some View {
        navigationDestination(for: Destination.self) { destination in
            switch destination {
            case let .detail(id):
                DetailView(id: id)
            case .about:
                AboutView()
            }
        }
    }
}
