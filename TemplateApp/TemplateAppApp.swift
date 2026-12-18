//
//  TemplateAppApp.swift
//  TemplateApp
//
//  Copyright © 2024 Q42. All rights reserved.
//

import Dependencies
import SwiftUI

@main
struct TemplateAppApp: App {
    @Dependency(\.context) var context
    @UIApplicationDelegateAdaptor var appDelegate: TemplateAppAppDelegate
    @State private var coordinator = AppCoordinator()

    init() {
        bootstrap()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(coordinator)
                .onOpenURL { url in
                    coordinator.open(url)
                }
        }
    }

    func bootstrap() {
        // don't bootstrap the app if we're testing
        guard context == .live else { return }

        prepareDependencies {
            $0.userRepository = UserRepository(
                userLocalDataSource: UserLocalDataSource(),
                userRemoteDataSource: UserRemoteDataSource()
            )

            $0.todoRepository = TodoRepository()
        }
    }
}
