import SwiftUI

struct OrbitRootView: View {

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
        .tint(.blue)
    }
}
