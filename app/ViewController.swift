import UIKit
import SwiftUI
import WebKit

// ViewController.swift
import UIKit

final class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        // … your main screen content
        
    }
}

/*
struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        uiView.load(request)
    }
}
 
 */

struct ContentView: View {
    var body: some View {
        WebView(url: URL(string: "https://sxript.ai/appprod")!) // put your URL here
            .edgesIgnoringSafeArea(.all)
    }
}

/*
 
 
 
 */


    /*final class WelcomeViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Héberge la vue SwiftUI avec un callback de fin
        let root = SXRIPTLoadingView {
            // Transition vers l’écran principal quand l’animation se termine
            self.goToMain()
        }

        let host = UIHostingController(rootView: root)
        addChild(host)
        host.view.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(host.view)

        NSLayoutConstraint.activate([
            host.view.topAnchor.constraint(equalTo: view.topAnchor),
            host.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            host.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            host.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        host.didMove(toParent: self)
    }

    private func goToMain() {
        // Remplace la pile par l’écran principal
        let main = ViewController()
        if let nav = self.navigationController {
            nav.setViewControllers([main], animated: true)
        } else {
            // fallback si pas de navigation controller
            view.window?.rootViewController = main
            view.window?.makeKeyAndVisible()
        }
    }
     
}
     
     */

