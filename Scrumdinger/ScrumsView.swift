//
//  ScrumsView.swift
//  Scrumdinger
//
//  Created by Sara Bistoncini on 17/12/25.
//

import SwiftUI
import ThemeKit


struct ScrumsView: View {
    @Binding var scrums: [DailyScrum]
    @State private var isPresentingNewScramView = false
    
    var body: some View {
        NavigationStack{
            List($scrums) {$scrum in
                NavigationLink(destination: DetailView(scrum: $scrum)){
                    CardView(scrum: scrum)
                }
                .listRowBackground(scrum.theme.mainColor)
            }
            .navigationTitle("Daily Scrums")
            .listRowSpacing(15)
            .padding(.top, 20)
            .toolbar{
                Button(action: {
                    isPresentingNewScramView = true
                }){
                    Image(systemName: "plus")
                }
                .accessibilityLabel("New Scrum")
            }
        }
        .sheet(isPresented: $isPresentingNewScramView){
            NewScrumSheet(scrums: $scrums)
        }
    }
}


#Preview {
    @Previewable @State var scrums = DailyScrum.sampleData
    ScrumsView(scrums: $scrums)
}
