import SwiftUI

struct RootView: View {
    @EnvironmentObject private var model: AppModel
    @State private var showLogin = false

    var body: some View {
        TabView {
            NavigationStack {
                G1SWebView(baseURL: model.baseURL, token: model.token, reloadNonce: model.webReloadNonce)
                    .navigationTitle("G1S")
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button {
                                showLogin = true
                            } label: {
                                Image(systemName: "person.badge.key")
                            }
                        }
                        ToolbarItem(placement: .topBarTrailing) {
                            Button {
                                model.webReloadNonce = UUID()
                            } label: {
                                Image(systemName: "arrow.clockwise")
                            }
                        }
                    }
                    .onAppear {
                        model.loadToken()
                        if model.token == nil || model.token?.isEmpty == true {
                            showLogin = true
                        }
                    }
            }
            .tabItem { Label("App", systemImage: "globe") }

            NavigationStack {
                DashboardPlaceholderView()
                    .navigationTitle("Dashboard")
            }
            .tabItem { Label("Dashboard", systemImage: "square.grid.2x2.fill") }
        }
        .sheet(isPresented: $showLogin) {
            LoginView()
                .environmentObject(model)
        }
    }
}

private struct DashboardPlaceholderView: View {
    @EnvironmentObject private var model: AppModel

    var body: some View {
        List {
            Section("Status") {
                LabeledContent("Base URL", value: model.baseURL.absoluteString)
                LabeledContent("Token", value: (model.token?.isEmpty == false) ? "Present" : "Missing")
                LabeledContent("Bundle ID", value: "com.eperf.g1s")
            }

            Section("Next") {
                Text("We’ll keep the full web app available under the App tab, and gradually replace high-traffic pages with native screens.")
            }
        }
    }
}
