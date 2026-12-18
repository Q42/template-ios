//
//  OnboardingUITests.swift
//  TemplateAppUITests
//
//  Copyright © 2026 Q42. All rights reserved.
//

import XCTest

final class OnboardingUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testCompletingOnboardingShowsHome() {
        let app = XCUIApplication()
        // Starts as a first launch, whatever an earlier run stored.
        app.launchArguments = ["-hasCompletedOnboarding", "NO"]
        app.launch()

        let onboardingView = app.otherElements["OnboardingView"]
        let getStartedButton = onboardingView.buttons["getStartedButton"]

        XCTAssertTrue(onboardingView.waitForExistence(timeout: 5))

        getStartedButton.tap()

        XCTAssertTrue(app.otherElements["HomeView"].waitForExistence(timeout: 5))
        XCTAssertTrue(onboardingView.waitForNonExistence(timeout: 5))
    }
}
