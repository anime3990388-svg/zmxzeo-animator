import SwiftUI

@main
struct ZMXEOAnimatorApp: App {
    var body: some Scene {
        WindowGroup {
            DashboardView()
                .preferredColorScheme(.dark)
        }
    }
}

struct DashboardView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.025, green: 0.03, blue: 0.09)
                    .ignoresSafeArea()

                VStack(alignment: .leading, spacing: 28) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("ZMXZEO")
                            .font(.system(size: 15, weight: .bold))
                            .tracking(5)
                            .foregroundStyle(.purple)

                        Text("ANIMATOR")
                            .font(.system(size: 34, weight: .black))

                        Text("Your anime animation studio.")
                            .foregroundStyle(.gray)
                    }

                    Button(action: {}) {
                        Label("Create New Project", systemImage: "plus")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.purple.gradient)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("RECENT PROJECTS")
                            .font(.caption.bold())
                            .tracking(2)
                            .foregroundStyle(.gray)

                        ContentUnavailableView(
                            "No Projects Yet",
                            systemImage: "film",
                            description: Text("Your animation projects will appear here.")
                        )
                    }

                    Spacer()
                }
                .padding(24)
                .foregroundStyle(.white)
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}
