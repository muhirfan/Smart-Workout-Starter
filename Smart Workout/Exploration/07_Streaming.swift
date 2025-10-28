//
//  07_Streaming.swift
//  Smart Workout
//
//  Created by Muhammad Irfan on 28/10/25.
//

import FoundationModels
import Playgrounds

#Playground {
    //1. Creaate session
    let session = LanguageModelSession()

    // 2. Stream the response for real-time updates
    let responseStream = session.streamResponse(to: Prompt("Create workout recommendation to reduce weight"))

    // 3. Handle Streaming response
    print("Streaming response:")
    for try await partialResponse in responseStream {
        // Each iteration gives you updated content
        print("Partial: \(partialResponse.content)")
    }
}
