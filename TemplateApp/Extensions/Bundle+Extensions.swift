//
//  Bundle+Extensions.swift
//  TemplateApp
//
//  Created by Mathijs Bernson on 18/12/2026.
//  Copyright © 2026 Q42. All rights reserved.
//

import Foundation

extension Bundle {
    var version: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "-"
    }

    var build: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "-"
    }

    var commit: String {
        Bundle.main.infoDictionary?["GitCommitHash"] as? String ?? "-"
    }
}
