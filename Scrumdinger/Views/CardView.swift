//
//  CardView.swift
//  Scrumdinger
//
//  Created by Sara Bistoncini on 17/12/25.
//

import SwiftUI
import ThemeKit

struct CardView:View{
    let scrum: DailyScrum
    var body: some View{
        VStack(alignment: .leading, spacing: 5){
            Text(scrum.title)
                .font(.headline)
                .accessibilityAddTraits(.isHeader)
            Spacer()
            HStack {
                Label("\(scrum.attendees.count)", systemImage: "person.3")
                    .accessibilityLabel("\(scrum.attendees.count) attendees")
                Spacer()
                Label("\(scrum.lengthInMinutes)", systemImage: "clock")
                    .labelStyle(.trailingIcon)
                    .accessibilityLabel("\(scrum.lengthInMinutes) minute meeting")
            }
            .font(.caption)
            .padding(.leading, 8)
        }
        .padding()
        .foregroundColor(scrum.theme.accentColor)
    }
}

#Preview (traits: .fixedLayout(width: 400, height: 60)){
    let scrum = DailyScrum.sampleData[0]
    return CardView(scrum: scrum)
        .background(scrum.theme.mainColor)
}
