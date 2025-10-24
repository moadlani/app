import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        WKWebView()
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        uiView.load(request)
    }
}

struct WebContentView: View {
    var body: some View {
        WebView(url: URL(string: "https://sxript.ai/appmobile/appR.html")!)
            .edgesIgnoringSafeArea(.all)
    }
}
