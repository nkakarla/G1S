import SwiftUI

struct LoginView: View {
    @EnvironmentObject private var model: AppModel
    @Environment(\.dismiss) private var dismiss

    @State private var tokenText: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Token") {
                    SecureField("Paste your G1S token", text: $tokenText)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    Button("Save Token") {
                        let t = tokenText.trimmingCharacters(in: .whitespacesAndNewlines)
                        guard !t.isEmpty else { return }
                        model.saveToken(t)
                        dismiss()
                    }
                    .disabled(tokenText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

                    Button(role: .destructive) {
                        model.clearToken()
                        tokenText = ""
                        dismiss()
                    } label: {
                        Text("Clear Token")
                    }
                }

                Section("Notes") {
                    Text("Token is stored in Keychain. WebView injects it as cookie G1S_TOKEN.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("G1S Login")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
            .onAppear {
                model.loadToken()
                tokenText = model.token ?? ""
            }
        }
    }
}
