//
//  Instruction.swift
//  Smart Workout
//
//  Created by Muhammad Irfan on 28/10/25.
//

import FoundationModels
import Playgrounds

#Playground {
    // Session with instructions
    //1. Create instruction
    let instructions = Instructions("You are a helpful workout assistant. Keep responses concise. Keep responses professional but friendly.")

    //2. Create session that include the instruction
    let session = LanguageModelSession(instructions: instructions)
    //3. Create prompt for the response
    let response = try await session.respond(to: "What are the benefits of exercise?")
    print("Response: \(response.content)")
}
