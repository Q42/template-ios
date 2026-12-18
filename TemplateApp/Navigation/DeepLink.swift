//
//  DeepLink.swift
//  TemplateApp
//
//  Copyright © 2026 Q42. All rights reserved.
//

/// A place in the app that can be reached from outside of it: a URL, a notification, a widget or an App Intent.
///
/// ``DeepLinkParser`` converts these to and from URLs. ``AppCoordinator/open(_:)-(DeepLink)`` decides where each one lands.
enum DeepLink: Hashable, Sendable {
    case tab(AppTab)
    case detail(id: String)
    case about
}
