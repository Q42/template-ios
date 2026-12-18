//
//  DeepLinkParserTests.swift
//  TemplateAppTests
//
//  Copyright © 2026 Q42. All rights reserved.
//

import Foundation
@testable import TemplateApp
import Testing

struct DeepLinkParserTests {
    let parser = DeepLinkParser(scheme: "TemplateApp")

    @Test(arguments: [
        ("templateapp://home", DeepLink.tab(.home)),
        ("templateapp://settings", DeepLink.tab(.settings)),
        ("templateapp://settings/about", DeepLink.about),
        ("templateapp://detail/42", DeepLink.detail(id: "42")),
        ("TemplateApp://detail/42", DeepLink.detail(id: "42")),
    ])
    func parsesKnownURL(url: String, expected: DeepLink) throws {
        #expect(parser.deepLink(from: try #require(URL(string: url))) == expected)
    }

    @Test(arguments: [
        "otherapp://home",
        "https://example.com/home",
        "templateapp://unknown",
        "templateapp://detail",
        "templateapp://detail/42/extra",
        "templateapp://home/extra",
        "templateapp://settings/unknown",
    ])
    func rejectsUnknownURL(url: String) throws {
        #expect(parser.deepLink(from: try #require(URL(string: url))) == nil)
    }

    @Test(arguments: [
        DeepLink.tab(.home),
        DeepLink.tab(.settings),
        DeepLink.about,
        DeepLink.detail(id: "42"),
        DeepLink.detail(id: "with space"),
        DeepLink.detail(id: "with/slash"),
        DeepLink.detail(id: "with?query#fragment"),
        DeepLink.detail(id: "100%"),
    ])
    func roundTrips(deepLink: DeepLink) {
        #expect(parser.deepLink(from: parser.url(for: deepLink)) == deepLink)
    }
}
