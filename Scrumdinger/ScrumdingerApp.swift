//
//  ScrumdingerApp.swift
//  Scrumdinger
//
//  Created by Sara Bistoncini on 17/12/25.
//

import SwiftUI

@main
struct ScrumdingerApp: App {
    @State private var scrums = DailyScrum.sampleData
    
    var body: some Scene {
        WindowGroup {
            ScrumsView(scrums: $scrums)
        }
    }
}
