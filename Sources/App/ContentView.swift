import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Image(systemName: "text.viewfinder")
                    .font(.system(size: 48))
                    .foregroundStyle(.tint)
                Text("Teleprompter")
                    .font(.title2.bold())
                Text("Ready to build.")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("Scripts")
        }
    }
}

#Preview {
    ContentView()
}
