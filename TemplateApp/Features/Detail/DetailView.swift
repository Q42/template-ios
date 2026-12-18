//
//  DetailView.swift
//  TemplateApp
//
//  Copyright © 2026 Q42. All rights reserved.
//

import SwiftUI

/// An example screen that is only known by its identifier, so a deep link can open it without loading anything first.
struct DetailView: View {
    let id: String

    var body: some View {
        ContentUnavailableView(
            "Item \(id)",
            systemImage: "doc.text",
            description: Text("Load the item for this identifier here.")
        )
        .accessibilityIdentifier("DetailView")
        .navigationTitle("Detail")
    }
}

#Preview {
    NavigationStack {
        DetailView(id: "42")
    }
}
