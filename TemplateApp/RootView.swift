//
//  RootView.swift
//  TemplateApp
//
//  Copyright © 2024 Q42. All rights reserved.
//

import SwiftUI

struct RootView: View {
    @Environment(AppCoordinator.self) private var coordinator

    var body: some View {
        @Bindable var coordinator = coordinator

        TabView(selection: $coordinator.selectedTab) {
            NavigationStack(path: coordinator.path(for: .home)) {
                HomeView()
                    .appDestinations()
            }
            .tabItem { Label("Home", systemImage: "house") }
            .tag(AppTab.home)

            NavigationStack(path: coordinator.path(for: .settings)) {
                SettingsView()
                    .appDestinations()
            }
            .tabItem { Label("Settings", systemImage: "gearshape") }
            .tag(AppTab.settings)
        }
        .fullScreenCover(isPresented: $coordinator.isOnboardingPresented) {
            OnboardingView()
        }
    }
}

#Preview {
    RootView()
        .environment(AppCoordinator())
}
