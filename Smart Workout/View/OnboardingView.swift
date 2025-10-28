//
//  OnboardingView.swift
//  Smart Workout
//
//  Created by Muhammad Irfan on 27/10/25.
//

import SwiftUI

struct OnboardingView: View {
    // Persisted onboarding fields (simplified)
    @AppStorage("heightCm") private var heightCm: Double = 170
    @AppStorage("weightKg") private var weightKg: Double = 70
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding: Bool = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Your body metrics")
                    .font(.title2).bold()
                    .frame(maxWidth: .infinity, alignment: .leading)

                Text("Enter your current measurements. You can change these anytime in Settings.")
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Height")
                            Spacer()
                            Text("\(Int(heightCm)) cm").foregroundStyle(.secondary)
                        }
                        Slider(value: $heightCm, in: 120...220, step: 1)
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Weight")
                            Spacer()
                            Text(String(format: "%.1f kg", weightKg)).foregroundStyle(.secondary)
                        }
                        Slider(value: $weightKg, in: 35...200, step: 0.5)
                    }
                }

                Spacer()

                Button("Get Started") {
                    hasCompletedOnboarding = true
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Welcome")
        }
    }
}

#Preview {
    OnboardingView()
}

