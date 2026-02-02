import SwiftUI
import WebKit

struct G1SWebView: UIViewRepresentable {
    let baseURL: URL
    let token: String?
    let reloadNonce: UUID

    private let tokenCookieName = "G1S_TOKEN"

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()

        let web = WKWebView(frame: .zero, configuration: config)
        web.navigationDelegate = context.coordinator
        web.allowsBackForwardNavigationGestures = true
        web.scrollView.contentInsetAdjustmentBehavior = .never

        context.coordinator.webView = web
        context.coordinator.lastNonce = reloadNonce
        load(web, force: true)
        return web
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        if context.coordinator.lastNonce != reloadNonce {
            context.coordinator.lastNonce = reloadNonce
            load(uiView, force: true)
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    private func load(_ web: WKWebView, force: Bool) {
        let req = URLRequest(url: baseURL)
        if let token, !token.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            injectCookie(web, token: token) {
                if force { web.load(req) }
            }
        } else {
            if force { web.load(req) }
        }
    }

    private func injectCookie(_ web: WKWebView, token: String, completion: @escaping () -> Void) {
        guard let host = baseURL.host else { completion(); return }

        let props: [HTTPCookiePropertyKey: Any] = [
            .domain: host,
            .path: "/",
            .name: tokenCookieName,
            .value: token,
            .secure: "TRUE",
            .expires: Date().addingTimeInterval(60 * 60 * 24 * 30)
        ]

        guard let cookie = HTTPCookie(properties: props) else { completion(); return }

        web.configuration.websiteDataStore.httpCookieStore.setCookie(cookie) {
            completion()
        }
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        let parent: G1SWebView
        weak var webView: WKWebView?
        var lastNonce: UUID?

        init(_ parent: G1SWebView) { self.parent = parent }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            print("WebView nav failed:", error.localizedDescription)
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            print("WebView provisional failed:", error.localizedDescription)
        }
    }
}
