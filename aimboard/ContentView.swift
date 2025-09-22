//
//  ContentView.swift
//  aimboard
//
//  Created by Sarthak Gaud on 22/09/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Aimboard Widget")
                .font(.title2).bold()
            Text("How to use")
                .font(.headline)
            VStack(alignment: .leading, spacing: 8) {
                Text("1. Right‑click the desktop and choose ‘Edit Widgets’.")
                Text("2. Search for ‘Aimboard’. Add the Medium or Large widget.")
                Text("3. Right‑click the widget → ‘Edit Aimboard’.")
                Text("4. Fill Year, Month, Week, Today. Use commas, semicolons, or new lines for bullets.")
                Text("5. Adjust visible counts if you want more/less items per section.")
            }
            Divider()
            Text("Tips")
                .font(.headline)
            VStack(alignment: .leading, spacing: 8) {
                Text("• Headings show remaining days/hours.")
                Text("• Text wraps to two lines per bullet.")
                Text("• Background is translucent to match macOS.")
            }
            Spacer()
        }
        .padding(24)
        .frame(minWidth: 520, minHeight: 360)
    }
}

#Preview {
    ContentView()
}
