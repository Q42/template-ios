//
//  SettingsView.swift
//  TemplateApp
//
//  Copyright © 2026 Q42. All rights reserved.
//

import SwiftUI

struct SettingsView: View {
    @Environment(AppCoordinator.self) private var coordinator

    var body: some View {
        List {
            NavigationLink("About", value: Destination.about)

            Button("Show onboarding again") {
                coordinator.showOnboarding()
            }
            .accessibilityIdentifier("showOnboardingButton")
        }
        .accessibilityIdentifier("SettingsView")
        .navigationTitle("Settings")
    }
}

#Preview {
    NavigationStack {
        SettingsView()
            .appDestinations()
    }
    .environment(AppCoordinator())
}
