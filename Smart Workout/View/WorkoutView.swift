//
//  WorkoutView.swift
//  Smart Workout
//
//  Created by Muhammad Irfan on 27/10/25.
//

import SwiftUI
import FoundationModels

struct WorkoutView: View {
    @State private var showingSettings = false
    @State private var workouts: [WorkoutItem] = []
    @State private var recommendedWorkouts: [WorkoutItem] = []
    @State private var isGeneratingAI = false

    @AppStorage("weightKg") private var weightKg: Double = 70
    @AppStorage("heightCm") private var heightCm: Double = 170

    private var bmi: Double {
        let hMeters = heightCm / 100
        guard hMeters > 0 else { return 0 }
        return (weightKg / (hMeters * hMeters)).rounded(toPlaces: 1)
    }

    private var bmiCategory: String {
        switch bmi {
        case ..<18.5: return "Underweight"
        case 18.5..<25: return "Normal"
        case 25..<30: return "Overweight"
        default: return "Obese"
        }
    }
    
    private var bmiColor: Color {
        switch bmiCategory {
        case "Underweight": return .blue
        case "Normal": return .green
        case "Overweight": return .orange
        default: return .red
        }
    }

    private var dailyBurnRecommendation: Int {
        let hMeters = heightCm / 100
        guard hMeters > 0 else { return 200 }
        let idealBMI = 22.0
        let idealWeight = idealBMI * hMeters * hMeters
        let deltaKg = weightKg - idealWeight
        if deltaKg <= 0 { return 200 }
        let kcalPerKg = 7700.0
        let weeks = 8.0
        let perDay = (deltaKg * kcalPerKg) / (weeks * 7.0)
        return Int(perDay.rounded())
    }
    
    private var targetCalories: Int { dailyBurnRecommendation }

    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Your Stats")) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("BMI")
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        HStack(alignment: .firstTextBaseline, spacing: 12) {
                            Text("\(bmi, specifier: "%.1f")")
                                .font(.system(size: 34, weight: .semibold, design: .rounded))
                            Text(bmiCategory)
                                .font(.subheadline.weight(.semibold))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(bmiColor.opacity(0.15))
                                .foregroundStyle(bmiColor)
                                .clipShape(Capsule())
                        }

                        Text("Based on your weight and height, aim to burn around \(targetCalories) kcal/day to reach your goal.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                if !recommendedWorkouts.isEmpty {
                    Section(header: Text("AI Recommendations")) {
                        ForEach(recommendedWorkouts) { rec in
                            NavigationLink {
                                WorkoutDetailView(workout: rec)
                            } label: {
                                HStack(spacing: 12) {
                                    Image(systemName: rec.icon)
                                        .frame(width: 28)
                                        .foregroundStyle(.purple)
                                    VStack(alignment: .leading) {
                                        Text(rec.title)
                                            .font(.headline)
                                        Text(rec.subtitle)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                }
                                .padding(.vertical, 4)
                            }
                        }
                    }
                }

                let groups = Dictionary(grouping: workouts, by: { $0.category })
                ForEach(groups.keys.sorted(), id: \.self) { category in
                    Section(header: Text(category)) {
                        ForEach(groups[category] ?? []) { workout in
                            NavigationLink {
                                WorkoutDetailView(workout: workout)
                            } label: {
                                HStack(spacing: 12) {
                                    Image(systemName: workout.icon)
                                        .frame(width: 28)
                                        .foregroundStyle(.blue)
                                    VStack(alignment: .leading) {
                                        Text(workout.title)
                                            .font(.headline)
                                        Text(workout.subtitle)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                }
                                .padding(.vertical, 4)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Workouts")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingSettings = true
                    } label: {
                        Image(systemName: "gearshape")
                    }
                    .accessibilityLabel("Settings")
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task { await recommendWorkoutsWithAI() }
                    } label: {
                        Image(systemName: "wand.and.stars")
                    }
                    .disabled(isGeneratingAI)
                    .accessibilityLabel("AI Recommendation")
                }
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
            }
            .task {
                if workouts.isEmpty {
                    workouts = loadWorkouts()
                }
            }
        }
    }

    private func recommendWorkouts() {
        // Ensure we have workouts to choose from
        if workouts.isEmpty {
            workouts = loadWorkouts()
        }
        // Pick up to three random workouts as dummy AI recommendations
        recommendedWorkouts = Array(workouts.shuffled().prefix(3))
    }

    @MainActor
    private func recommendWorkoutsWithAI() async {
        // 1. Guard availability
        let availability = SystemLanguageModel.default.availability
        switch availability {
        case .available:
            break
        case .unavailable(.deviceNotEligible):
            // Fallback to local random picks
            recommendWorkouts()
            return
        case .unavailable(.appleIntelligenceNotEnabled):
            recommendWorkouts()
            return
        case .unavailable(.modelNotReady):
            recommendWorkouts()
            return
        case .unavailable(_):
            recommendWorkouts()
            return
        }

        // 2. Ensure workout catalog is loaded to help the model with categories/icons in the prompt
        if workouts.isEmpty {
            workouts = loadWorkouts()
        }

        isGeneratingAI = true
        defer { isGeneratingAI = false }

        do {
            //3.  Instructions to steer the model

            //4. Create session
           
            //5.  Build a focused prompt that includes BMI context and a rough daily target

            // Ask for structured output using Guided Generation directly into WorkoutItem array



            // Ensure exactly three items (fallback if fewer)
            
        } catch {
            // On any failure, use the local random fallback
            recommendWorkouts()
        }
    }
}

#Preview {
    WorkoutView()
}

private func loadWorkouts() -> [WorkoutItem] {
    guard let url = Bundle.main.url(forResource: "workouts", withExtension: "json") else {
        return []
    }
    do {
        let data = try Data(contentsOf: url)
        struct Root: Codable { let workouts: [WorkoutItem] }
        let root = try JSONDecoder().decode(Root.self, from: data)
        return root.workouts
    } catch {
        return []
    }
}

extension Double {
    func rounded(toPlaces places: Int) -> Double {
        guard places >= 0 else { return self }
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
}
