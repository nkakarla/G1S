import Foundation
import Combine

@MainActor
final class AppModel: ObservableObject {
    @Published var baseURL: URL = URL(string: "https://www.eperf.com/G1S/")!
    @Published var token: String? = nil
    @Published var webReloadNonce: UUID = UUID()

    func loadToken() {
        do {
            token = try KeychainStore.shared.get(account: "g1s_token", service: "com.eperf.g1s")
        } catch {
            token = nil
        }
    }

    func saveToken(_ token: String) {
        do {
            try KeychainStore.shared.set(token, account: "g1s_token", service: "com.eperf.g1s")
            self.token = token
            self.webReloadNonce = UUID()
        } catch {
            self.token = nil
        }
    }

    func clearToken() {
        KeychainStore.shared.delete(account: "g1s_token", service: "com.eperf.g1s")
        token = nil
        webReloadNonce = UUID()
    }
}
