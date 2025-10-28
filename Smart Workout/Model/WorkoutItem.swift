//
//  WorkoutItem.swift
//  Smart Workout
//
//  Created by Assistant on 27/10/25.
//

import Foundation
import FoundationModels

@Generable
struct WorkoutItem: Identifiable, Codable, Equatable {
    let id: String

    @Guide(description: "Short workout title (2–5 words)")
    var title: String

    @Guide(description: "Short subtitle describing focus (e.g., 'Low‑impact cardio')")
    var subtitle: String

    @Guide(description: "A valid SF Symbols name for the workout icon (e.g., 'figure.walk', 'dumbbell')")
    var icon: String

    @Guide(description: "General category such as Cardio, Strength, Mobility, HIIT, Core")
    var category: String

    @Guide(description: "Brief, beginner‑safe description (1–2 sentences)")
    var description: String

    init(id: String = UUID().uuidString, title: String, subtitle: String, icon: String, category: String, description: String) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.category = category
        self.description = description
    }

    private enum CodingKeys: String, CodingKey {
        case id, title, subtitle, icon, category, description
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id) ?? UUID().uuidString
        self.title = try container.decode(String.self, forKey: .title)
        self.subtitle = try container.decode(String.self, forKey: .subtitle)
        self.icon = try container.decode(String.self, forKey: .icon)
        self.category = try container.decode(String.self, forKey: .category)
        self.description = try container.decode(String.self, forKey: .description)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(title, forKey: .title)
        try container.encode(subtitle, forKey: .subtitle)
        try container.encode(icon, forKey: .icon)
        try container.encode(category, forKey: .category)
        try container.encode(description, forKey: .description)
    }
}
