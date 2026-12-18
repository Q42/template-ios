//
//  HomeView.swift
//  TemplateApp
//
//  Copyright © 2024 Q42. All rights reserved.
//

import SwiftUI

struct HomeView: View {
    @State var viewModel = HomeViewModel()
    @Environment(AppCoordinator.self) private var coordinator

    var body: some View {
        VStack {
            switch viewModel.state {
            case let .data(userEmailTitle):
                if let userEmailTitle {
                    Text(userEmailTitle)
                        .accessibilityIdentifier("userEmailLabel")
                }
            case let .error(error):
                Text(error.localizedDescription)
                    .foregroundStyle(.red)
            case .loading:
                ProgressView()
            case .empty:
                EmptyView()
            }

            Button(.buttonRefresh) {
                Task {
                    await viewModel.refresh()
                }
            }
            .accessibilityIdentifier("refreshButton")

            Divider()

            NavigationLink("Show item 42", value: Destination.detail(id: "42"))
                .accessibilityIdentifier("showDetailButton")

            Button("Open About in Settings") {
                coordinator.open(.about)
            }
            .accessibilityIdentifier("openAboutButton")
        }
        .padding()
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("HomeView")
        .navigationTitle(.homeTitle)
    }
}

#Preview("Data") {
    @Previewable @State var viewModel = HomeViewModel()
    viewModel.state = .data(userEmailTitle: "hello@q42.nl")
    return HomeView(viewModel: viewModel)
        .environment(AppCoordinator())
}

#Preview("Loading") {
    @Previewable @State var viewModel = HomeViewModel()
    viewModel.state = .loading
    return HomeView(viewModel: viewModel)
        .environment(AppCoordinator())
}

#Preview("Empty") {
    @Previewable @State var viewModel = HomeViewModel()
    viewModel.state = .empty
    return HomeView(viewModel: viewModel)
        .environment(AppCoordinator())
}

#Preview("Error") {
    @Previewable @State var viewModel = HomeViewModel()
    viewModel.state = .error(TemplateAppError(message: "Example error message"))
    return HomeView(viewModel: viewModel)
        .environment(AppCoordinator())
}
