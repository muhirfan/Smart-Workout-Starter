//
//  ExploringPlayground.swift
//  Smart Workout
//
//  Created by Muhammad Irfan on 27/10/25.
//

import FoundationModels
import Playgrounds

#Playground {
    //Single turn
    //1. Create Session
    let session = LanguageModelSession()
    //2. Create prompt for the response
    let response = try await session.respond(to: "Workout recommendation to reduce weight")
    print("Response: \(response.content)")
}

