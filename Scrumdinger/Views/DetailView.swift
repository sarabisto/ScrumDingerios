import SwiftUI
import ThemeKit


struct DetailView: View {
    @Binding var scrum: DailyScrum


    @State private var editingScrum = DailyScrum.emptyScrum
    @State private var isPresentingEditView = false
    
    var body: some View {
        List {
            Section(header: Text("Meeting Info")) {
                NavigationLink(destination: MeetingView(scrum: $scrum)) {
                    Label("Start Meeting", systemImage: "timer")
                        .font(.headline)
                        .foregroundColor(scrum.theme.accentColor)
                    
                }
                HStack {
                    Label("Length", systemImage: "clock")
                        .foregroundColor(scrum.theme.accentColor)
                    Spacer()
                    Text("\(scrum.lengthInMinutes) minutes")
                }
                .accessibilityElement(children: .combine)
                HStack {
                    Label("Theme", systemImage: "paintpalette")
                        .foregroundColor(scrum.theme.accentColor)
                    Spacer()
                    Text(scrum.theme.name)
                        .padding(4)
                        .foregroundColor(scrum.theme.textColor)
                        .background(scrum.theme.mainColor)
                        .cornerRadius(4)
                }
                .accessibilityElement(children: .combine)
            }
            Section(header: Text("Attendees")) {
                ForEach(scrum.attendees) { attendee in
                    Label(attendee.name, systemImage: "person")
                        .foregroundColor(scrum.theme.accentColor)
                }
            }
            Section(header: Text("History")){
                if scrum.history.isEmpty{
                    Label("No meeting yet", systemImage: "calendar.badge.exclamationmark")
                        .foregroundColor(scrum.theme.accentColor)
                }
                ForEach(scrum.history){ history in
                    HStack{
                        Image(systemName: "calendar")
                        Text(history.date, style: .date)
                    }
                }
            }
        }
        .navigationTitle(scrum.title)
        .toolbar {
            Button("Edit") {
                isPresentingEditView = true
                editingScrum = scrum
            }
        }
        .sheet(isPresented: $isPresentingEditView) {
            NavigationStack {
                DetailEditView(scrum: $editingScrum, saveEdits: {
                    dailyScrum in scrum = editingScrum
                })
                .navigationTitle(scrum.title)
            }
        }
    }
}


#Preview {
    @Previewable @State var scrum = DailyScrum.sampleData[0]
    NavigationStack {
        DetailView(scrum: $scrum)
    }
}
