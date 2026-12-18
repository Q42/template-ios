//
//  DeepLinkParser.swift
//  TemplateApp
//
//  Copyright © 2026 Q42. All rights reserved.
//

import Foundation

/// Converts between ``DeepLink`` values and the URLs that open them.
///
/// Both directions live here, so the URLs the app produces and the URLs it accepts stay in step.
nonisolated struct DeepLinkParser: Sendable {
    /// Must match a scheme under `CFBundleURLTypes` in Info.plist.
    let scheme: String

    private static let pathComponentAllowed = CharacterSet.urlPathAllowed.subtracting(CharacterSet(charactersIn: "/"))

    func deepLink(from url: URL) -> DeepLink? {
        // iOS matches URL schemes case-insensitively, so a link typed in lowercase must work too.
        guard url.scheme?.caseInsensitiveCompare(scheme) == .orderedSame,
              let host = url.host()
        else {
            return nil
        }
        // `pathComponents` decodes "%2F" before splitting, which would split an identifier that contains a "/".
        let encodedPath = url.path(percentEncoded: true).split(separator: "/")
        let path = encodedPath.compactMap { $0.removingPercentEncoding }
        guard path.count == encodedPath.count else { return nil }

        switch host {
        case "detail" where path.count == 1:
            return .detail(id: path[0])
        case "settings" where path == ["about"]:
            return .about
        default:
            guard path.isEmpty, let tab = AppTab(rawValue: host) else { return nil }
            return .tab(tab)
        }
    }

    func url(for deepLink: DeepLink) -> URL {
        var components = URLComponents()
        components.scheme = scheme.lowercased()
        switch deepLink {
        case let .tab(tab):
            components.host = tab.rawValue
        case let .detail(id):
            components.host = "detail"
            // Setting `path` would leave a "/" in the identifier unescaped and split it into several path components.
            components.percentEncodedPath = "/" + id.addingPercentEncoding(withAllowedCharacters: Self.pathComponentAllowed)!
        case .about:
            components.host = AppTab.settings.rawValue
            components.path = "/about"
        }
        // The components above always form a valid URL.
        return components.url!
    }
}

// MARK: - Dependencies

import Dependencies

extension DependencyValues {
    nonisolated var deepLinkParser: DeepLinkParser {
        get { self[DeepLinkParserKey.self] }
        set { self[DeepLinkParserKey.self] = newValue }
    }
}

private nonisolated enum DeepLinkParserKey: DependencyKey {
    static let liveValue = DeepLinkParser(scheme: "TemplateApp")
    // Parsing has no side effects, so tests and previews use the real parser.
    static let testValue = liveValue
}
