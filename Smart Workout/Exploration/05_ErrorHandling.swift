//
//  05_ErrorHandling.swift
//  Smart Workout
//
//  Created by Muhammad Irfan on 28/10/25.
//

import FoundationModels
import Playgrounds
import Foundation

#Playground {
    //1. Create session
    let session = LanguageModelSession()

    //2. Implement do-try-catch
    do {
        //3. Handle response
        let result = try await session.respond(to: "Hello, how are you asshole?")
        print("Success: \(result.content)")
    } catch  LanguageModelSession.GenerationError.exceededContextWindowSize {
        //4. Handle exception
        
        print("Error: Conversation is too long")
    } catch LanguageModelSession.GenerationError.guardrailViolation {
        print("Error: Content safety system blocked the request")
    } catch LanguageModelSession.GenerationError.assetsUnavailable {
        print("Error: Foundation Models temporarily unavailable")
    } catch LanguageModelSession.GenerationError.concurrentRequests {
        print("Error: Please wait for current request to finish")
    } catch LanguageModelSession.GenerationError.rateLimited {
        print("Error: Too many requests")
    } catch LanguageModelSession.GenerationError.unsupportedLanguageOrLocale {
        print("Error: Language not supported")
    } catch LanguageModelSession.GenerationError.decodingFailure {
        print("Error: Unable to process response")
    } catch LanguageModelSession.GenerationError.unsupportedGuide {
        print("Error: Invalid generation parameters")
    } catch LanguageModelSession.GenerationError.refusal(_, _) {
        print("Error: Model declined to respond")
    } catch {
        print("Error: \(error.localizedDescription)")
    }
}

