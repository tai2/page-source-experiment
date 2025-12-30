//
//  ContentView.swift
//  big-page-source-example
//
//  Created by Taiju Muto on 2025/12/26.
//

import SwiftUI

struct ContentView: View {
    let itemCount = 1000

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                Text("Big Page Source Example")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding()
                    .accessibilityIdentifier("title")

                Text("This view contains \(itemCount) elements to test Appium page source retrieval")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.bottom, 20)
                    .accessibilityIdentifier("subtitle")

                ForEach(0..<itemCount, id: \.self) { index in
                    HStack(spacing: 12) {
                        Image(systemName: iconName(for: index))
                            .foregroundColor(colorForIndex(index))
                            .frame(width: 30, height: 30)
                            .accessibilityIdentifier("icon_\(index)")

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Item \(index)")
                                .font(.headline)
                                .accessibilityIdentifier("item_title_\(index)")

                            Text("Description for item number \(index)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .accessibilityIdentifier("item_description_\(index)")
                        }

                        Spacer()

                        Button(action: {
                            print("Button \(index) tapped")
                        }) {
                            Text("Action")
                                .font(.caption)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                        .accessibilityIdentifier("button_\(index)")
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                    .background(backgroundColorForIndex(index))
                    .cornerRadius(10)
                    .padding(.horizontal)
                    .accessibilityIdentifier("row_\(index)")
                }
            }
            .padding(.vertical)
        }
    }

    func iconName(for index: Int) -> String {
        let icons = ["star.fill", "heart.fill", "bell.fill", "gear", "person.fill",
                     "folder.fill", "doc.fill", "cart.fill", "envelope.fill", "phone.fill"]
        return icons[index % icons.count]
    }

    func colorForIndex(_ index: Int) -> Color {
        let colors: [Color] = [.blue, .red, .green, .orange, .purple, .pink, .yellow, .cyan]
        return colors[index % colors.count]
    }

    func backgroundColorForIndex(_ index: Int) -> Color {
        return index % 2 == 0 ? Color.gray.opacity(0.1) : Color.gray.opacity(0.05)
    }
}

#Preview {
    ContentView()
}
