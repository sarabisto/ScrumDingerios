//
//  DailyScrum+Sample.swift
//  Scrumdinger
//
//  Created by Sara Bistoncini on 17/12/25.
//

import Foundation
import ThemeKit


extension DailyScrum {
    static let sampleData: [DailyScrum] =
    [
        DailyScrum(title: "Design",
                   attendees: ["Cathy", "Daisy", "Simon", "Jonathan"],
                   lengthInMinutes: 10,
                   theme: .darkBrown),
        DailyScrum(title: "App Dev",
                   attendees: ["Katie", "Gray", "Euna", "Luis", "Darla"],
                   lengthInMinutes: 5,
                   theme: .lightBrown),
        DailyScrum(title: "Web Dev",
                   attendees: ["Chella", "Chris", "Christina", "Eden", "Karla", "Lindsey", "Aga", "Chad", "Jenn", "Sarah"],
                   lengthInMinutes: 5,
                   theme: .green),
        DailyScrum(title: "Music group",
                   attendees: ["Luke", "Mary", "Josh"],
                   lengthInMinutes: 3,
                   theme: .gray),
        DailyScrum(title: "Study session",
                   attendees: ["Enzo", "Fabio", "Isa", "Asia", "Sara", "Eli"],
                   lengthInMinutes: 8,
                   theme: .darkGreen),
        DailyScrum(title: "Gym",
                   attendees: ["Matteo", "Marco", "Elisa"],
                   lengthInMinutes: 23,
                   theme: .darkerGreen),
        DailyScrum(title: "Reading",
                   attendees: ["Chiara", "Chris", "Christina", "Josh", "Elisa", "Lindsey", "Aga"],
                   lengthInMinutes: 6,
                   theme: .cream)
    ]
}
