//
//  SettingsView.swift
//  Smart Workout
//
//  Created by Muhammad Irfan on 27/10/25.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("heightCm") private var heightCm: Double = 170
    @AppStorage("weightKg") private var weightKg: Double = 70

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Body Metrics")) {
                    HStack {
                        Text("Height")
                        Spacer()
                        Text("\(Int(heightCm)) cm").foregroundStyle(.secondary)
                    }
                    Slider(value: $heightCm, in: 120...220, step: 1)

                    HStack {
                        Text("Weight")
                        Spacer()
                        Text(String(format: "%.1f kg", weightKg)).foregroundStyle(.secondary)
                    }
                    Slider(value: $weightKg, in: 35...200, step: 0.5)
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
