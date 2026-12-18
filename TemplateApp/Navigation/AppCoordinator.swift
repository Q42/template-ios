//
//  AppCoordinator.swift
//  TemplateApp
//
//  Copyright © 2026 Q42. All rights reserved.
//

import Dependencies
import SwiftUI

/// Owns the app's navigation state: the selected tab, a navigation path per tab and the onboarding cover.
///
/// Views bind to this state, so navigating in code means changing it. Everything that enters the app from
/// outside goes through ``open(_:)-(DeepLink)``.
@Observable
final class AppCoordinator {
    var selectedTab: AppTab = .home
    var paths: [AppTab: [Destination]] = [:]
    var isOnboardingPresented: Bool

    @ObservationIgnored @Dependency(\.deepLinkParser) private var parser
    @ObservationIgnored private let userDefaults: UserDefaults

    private static let hasCompletedOnboardingKey = "hasCompletedOnboarding"

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        isOnboardingPresented = !userDefaults.bool(forKey: Self.hasCompletedOnboardingKey)
    }

    /// The navigation path of a tab's `NavigationStack`.
    func path(for tab: AppTab) -> Binding<[Destination]> {
        Binding(
            get: { self.paths[tab, default: []] },
            set: { self.paths[tab] = $0 }
        )
    }

    func push(_ destination: Destination) {
        guard paths[selectedTab]?.last != destination else { return }
        paths[selectedTab, default: []].append(destination)
    }

    /// Shows a tab from its root, as if it was tapped twice.
    func select(_ tab: AppTab) {
        selectedTab = tab
        paths[tab] = []
    }

    // MARK: Deep links

    func open(_ url: URL) {
        guard let deepLink = parser.deepLink(from: url) else { return }
        open(deepLink)
    }

    /// Shows a deep link's destination in the tab that owns it, with only that destination on the tab's stack.
    func open(_ deepLink: DeepLink) {
        // The cover would hide the destination. Onboarding is not marked as completed, so it returns on the next launch.
        isOnboardingPresented = false

        switch deepLink {
        case let .tab(tab):
            select(tab)
        case let .detail(id):
            show(.detail(id: id), in: .home)
        case .about:
            show(.about, in: .settings)
        }
    }

    private func show(_ destination: Destination, in tab: AppTab) {
        selectedTab = tab
        paths[tab] = [destination]
    }

    // MARK: Onboarding

    func completeOnboarding() {
        userDefaults.set(true, forKey: Self.hasCompletedOnboardingKey)
        isOnboardingPresented = false
    }

    func showOnboarding() {
        isOnboardingPresented = true
    }
}
