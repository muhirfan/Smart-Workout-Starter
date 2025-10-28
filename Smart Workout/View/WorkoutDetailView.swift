//
//  WorkoutDetailView.swift
//  Smart Workout
//
//  Created by Assistant on 27/10/25.
//

import SwiftUI
import FoundationModels

struct WorkoutDetailView: View {
    let workout: WorkoutItem
    
    @State private var isGenerating = false
    @State private var generatedPlan: String?
    @State private var generationError: String?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header
                
                GroupBox("Description") {
                    Text(workout.description)
                }
                
                GroupBox("Smart Plan") {
                    VStack(alignment: .leading, spacing: 12) {
                        if let generatedPlan {
                            Text(generatedPlan)
                                .textSelection(.enabled)
                        } else if isGenerating {
                            HStack(spacing: 8) {
                                ProgressView()
                                Text("Generating personalized details...")
                            }
                        } else if let generationError {
                            Text(generationError)
                                .foregroundStyle(.red)
                        } else {
                            Text("Use the button below to generate a tailored description, tips, and progression ideas for this workout.")
                                .foregroundStyle(.secondary)
                        }
                        
                        Button {
                            Task { await generateWorkoutDetail() }
                        } label: {
                            Label("Generate Smart Plan", systemImage: "sparkles")
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(isGenerating)
                    }
                }
            }
            .padding()
        }
        .navigationTitle(workout.title)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var header: some View {
        HStack(spacing: 12) {
            Image(systemName: workout.icon)
                .font(.largeTitle)
            VStack(alignment: .leading) {
                Text(workout.title).font(.title2).bold()
                Text(workout.subtitle).foregroundStyle(.secondary)
            }
        }
        .padding(.bottom, 8)
    }
}

// MARK: - Generation
private extension WorkoutDetailView {
    @MainActor func generateWorkoutDetail() async {
        generationError = nil
        generatedPlan = nil
        isGenerating = true
        defer { isGenerating = false }
        
        
        //1. Check model availability before generating
        let availability = SystemLanguageModel.default.availability
        switch availability {
        case .available:
            break // proceed
        case .unavailable(.deviceNotEligible):
            self.generationError = "This device doesn't support Apple Intelligence."
            return
        case .unavailable(.appleIntelligenceNotEnabled):
            self.generationError = "Please enable Apple Intelligence in Settings to generate a Smart Plan."
            return
        case .unavailable(.modelNotReady):
            self.generationError = "The on‑device model is downloading or preparing. Please try again shortly."
            return
        case .unavailable(let reason):
            self.generationError = "Model unavailable: \(reason)."
            return
        }
        
        do {
            //2. Create concise, safety‑first instructions to steer the model
     
            
            //3.  Create a fresh session
           
            
            //4.  Setup the options for sampling - Slightly creative, but grounded
           
            
            //5. Build a simple prompt from the workout data.
          

            //6a. handle response
           
            
            //6b. Stream snapshots and update the plan as content arrives
            
            
        } catch {
            //7. Catch the error
            // Fall back to a local template if generation fails
        }
    }
    
    func fallbackGeneratedText() -> String {
        """
        This session focuses on efficient, sustainable effort to build consistency and confidence. Keep movements smooth and prioritize good form over speed.
        
        • Warm up for 3–5 minutes to raise your heart rate and loosen joints.
        • Maintain steady breathing—inhale through the nose, exhale through the mouth.
        • Use controlled tempo: avoid rushing the hardest reps.
        • Keep posture tall; brace your core to protect your lower back.
        • Finish with light mobility to reduce tightness.
        
        Next time: add 2–5 minutes or a small intensity increase if today felt comfortable.
        """
    }
}


#Preview {
    WorkoutDetailView(
        workout: WorkoutItem(
            title: "Upper Body Strength",
            subtitle: "Push/Pull basics",
            icon: "dumbbell",
            category: "Strength",
            description: "A balanced session focusing on foundational push and pull movements to build upper‑body strength and stability."
        )
    )
}

