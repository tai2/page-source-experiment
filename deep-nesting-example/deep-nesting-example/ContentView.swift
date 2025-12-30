//
//  ContentView.swift
//  deep-nesting-example
//
//  Created by Taiju Muto on 2025/12/26.
//

import SwiftUI

struct NestedView: View {
    let level: Int
    let maxDepth: Int = 60

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("Level \(level)")
                .font(.system(size: 12))
                .accessibilityIdentifier("level-\(level)")

            if level < maxDepth - 1 {
                NestedView(level: level + 1)
                    .padding(.leading, 4)
            }
        }
        .accessibilityElement(children: .contain)
    }
}

struct ContentView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text("Deep Nesting Test - 60 Levels")
                    .font(.headline)
                    .padding(.bottom, 8)

                NestedView(level: 0)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
