import SwiftUI
import WebKit

@main
struct XingxiuUniApp: App {
  var body: some Scene {
    WindowGroup { ContentView().ignoresSafeArea() }
  }
}

struct ContentView: UIViewRepresentable {
  func makeUIView(context: Context) -> WKWebView {
    let config = WKWebViewConfiguration()
    config.allowsInlineMediaPlayback = true
    let webView = WKWebView(frame: .zero, configuration: config)
    webView.scrollView.contentInsetAdjustmentBehavior = .never
    if let root = Bundle.main.url(forResource: "WebRoot", withExtension: nil),
       let index = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "WebRoot") {
      webView.loadFileURL(index, allowingReadAccessTo: root)
    }
    return webView
  }
  func updateUIView(_ uiView: WKWebView, context: Context) {}
}
