//
//  MultiTurn.swift
//  Smart Workout
//
//  Created by Muhammad Irfan on 27/10/25.
//

import FoundationModels
import Playgrounds

#Playground {
    //Multi turn: Reuse the same session to maintain conversation context.
    //1. Create Session
    let session = LanguageModelSession()
    //2. Create prompt for the response 1
    let response1 = try await session.respond(to: "I want to reduce 10 kg in a month")
    //2. Create prompt for the response 2
    let response2 = try await session.respond(to: "Give me recommendation workout")
    print("Response: \(response2)")
}
