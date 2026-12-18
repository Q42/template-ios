//
//  AppCoordinatorTests.swift
//  TemplateAppTests
//
//  Copyright © 2026 Q42. All rights reserved.
//

import Dependencies
import Foundation
@testable import TemplateApp
import Testing

struct AppCoordinatorTests {
    // A fresh suite per test, so onboarding state never leaks between tests or into the app.
    let userDefaults = UserDefaults(suiteName: UUID().uuidString)!

    func makeCoordinator(hasCompletedOnboarding: Bool = true) -> AppCoordinator {
        userDefaults.set(hasCompletedOnboarding, forKey: "hasCompletedOnboarding")
        return AppCoordinator(userDefaults: userDefaults)
    }

    // MARK: Deep links

    @Test("Deep link selects the owning tab and replaces its path") func deepLinkSelectsOwningTabAndReplacesPath() {
        let coordinator = makeCoordinator()
        coordinator.selectedTab = .settings
        coordinator.paths[.home] = [.detail(id: "1"), .detail(id: "2")]

        coordinator.open(.detail(id: "42"))

        #expect(coordinator.selectedTab == .home)
        #expect(coordinator.paths[.home] == [.detail(id: "42")])
    }

    @Test("Deep link leaves other tabs alone") func deepLinkLeavesOtherTabsAlone() {
        let coordinator = makeCoordinator()
        coordinator.paths[.home] = [.detail(id: "1")]

        coordinator.open(.about)

        #expect(coordinator.selectedTab == .settings)
        #expect(coordinator.paths[.settings] == [.about])
        #expect(coordinator.paths[.home] == [.detail(id: "1")])
    }

    @Test("Deep link to a tab shows it from its root") func deepLinkToTabShowsRoot() {
        let coordinator = makeCoordinator()
        coordinator.paths[.settings] = [.about]

        coordinator.open(.tab(.settings))

        #expect(coordinator.selectedTab == .settings)
        #expect(coordinator.paths[.settings] == [])
    }

    @Test("URL is parsed and opened") func urlIsParsedAndOpened() throws {
        let coordinator = makeCoordinator()

        coordinator.open(try #require(URL(string: "templateapp://detail/42")))

        #expect(coordinator.paths[.home] == [.detail(id: "42")])
    }

    @Test("URL is parsed with the injected parser") func urlIsParsedWithInjectedParser() throws {
        let coordinator = withDependencies {
            $0.deepLinkParser = DeepLinkParser(scheme: "otherapp")
        } operation: {
            makeCoordinator()
        }

        coordinator.open(try #require(URL(string: "otherapp://detail/42")))

        #expect(coordinator.paths[.home] == [.detail(id: "42")])
    }

    @Test("Unknown URL changes nothing") func unknownURLChangesNothing() throws {
        let coordinator = makeCoordinator()
        coordinator.selectedTab = .settings

        coordinator.open(try #require(URL(string: "templateapp://unknown")))

        #expect(coordinator.selectedTab == .settings)
        #expect(coordinator.paths.isEmpty)
    }

    // MARK: Navigation

    @Test("Push appends to the selected tab") func pushAppendsToSelectedTab() {
        let coordinator = makeCoordinator()

        coordinator.push(.detail(id: "42"))

        #expect(coordinator.paths[.home] == [.detail(id: "42")])
    }

    @Test("Push of the destination on top is ignored") func pushOfTopDestinationIsIgnored() {
        let coordinator = makeCoordinator()

        coordinator.push(.detail(id: "42"))
        coordinator.push(.detail(id: "42"))

        #expect(coordinator.paths[.home] == [.detail(id: "42")])
    }

    // MARK: Onboarding

    @Test("Onboarding is presented until it is completed") func onboardingIsPresentedUntilCompleted() {
        let coordinator = makeCoordinator(hasCompletedOnboarding: false)
        #expect(coordinator.isOnboardingPresented)

        coordinator.completeOnboarding()

        #expect(!coordinator.isOnboardingPresented)
        #expect(!AppCoordinator(userDefaults: userDefaults).isOnboardingPresented)
    }

    @Test("Deep link dismisses onboarding without completing it") func deepLinkDismissesOnboardingWithoutCompletingIt() {
        let coordinator = makeCoordinator(hasCompletedOnboarding: false)

        coordinator.open(.detail(id: "42"))

        #expect(!coordinator.isOnboardingPresented)
        #expect(coordinator.paths[.home] == [.detail(id: "42")])
        #expect(AppCoordinator(userDefaults: userDefaults).isOnboardingPresented)
    }
}
