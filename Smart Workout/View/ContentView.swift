//
//  ContentView.swift
//  Smart Workout
//
//  Created by Muhammad Irfan on 27/10/25.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding: Bool = false

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                WorkoutView()
            } else {
                OnboardingView()
            }
        }
    }
}

#Preview {
    ContentView()
}
