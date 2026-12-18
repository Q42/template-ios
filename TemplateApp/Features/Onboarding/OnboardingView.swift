//
//  OnboardingView.swift
//  TemplateApp
//
//  Copyright © 2026 Q42. All rights reserved.
//

import SwiftUI

struct OnboardingView: View {
    @Environment(AppCoordinator.self) private var coordinator

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "hand.wave")
                .font(.system(size: 64))
                .foregroundStyle(.tint)
                .accessibilityHidden(true)

            Text("Welcome")
                .font(.largeTitle.bold())

            Text("Explain what the app does here, or ask for permissions before the user starts.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            Spacer()

            Button {
                coordinator.completeOnboarding()
            } label: {
                Text("Get started")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .accessibilityIdentifier("getStartedButton")
        }
        .padding()
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("OnboardingView")
    }
}

#Preview {
    OnboardingView()
        .environment(AppCoordinator())
}
