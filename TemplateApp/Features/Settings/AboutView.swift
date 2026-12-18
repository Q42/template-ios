//
//  AboutView.swift
//  TemplateApp
//
//  Copyright © 2026 Q42. All rights reserved.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        List {
            LabeledContent("Version", value: Bundle.main.version)
            LabeledContent("Build", value: Bundle.main.build)
            LabeledContent("Commit", value: Bundle.main.commit)
        }
        .accessibilityIdentifier("AboutView")
        .navigationTitle("About")
    }
}

#Preview {
    NavigationStack {
        AboutView()
    }
}
