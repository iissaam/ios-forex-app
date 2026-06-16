import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            LearnHomeView()
                .tabItem { Label("Learn", systemImage: "book.fill") }

            PracticeHomeView()
                .tabItem { Label("Practice", systemImage: "chart.bar.xaxis") }

            JournalView()
                .tabItem { Label("Journal", systemImage: "square.and.pencil") }

            ProgressDashboardView()
                .tabItem { Label("Progress", systemImage: "chart.pie.fill") }
        }
        .tint(Theme.accent)
    }
}

#Preview {
    ContentView().environmentObject(AppState())
}
