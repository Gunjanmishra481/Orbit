import SwiftUI

struct OrbitRootView: View {

    @AppStorage("colorblindMode") private var colorblindMode = false

    var body: some View {

        TabView {

            NavigationStack {
                OrbitHomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }

            ListsView()
                .tabItem {
                    Label("Lists", systemImage: "checklist")
                }
        }
        .tint(colorblindMode ? Color.primary : Color.blue)
        .environment(\.colorblindMode, colorblindMode)
    }
}
