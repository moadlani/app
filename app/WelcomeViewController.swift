import UIKit
import SwiftUI

/// Dummy SwiftUI loading/animation view
/*struct SXRIPTLoadingView: View {
    var onFinish: () -> Void

    @State private var animate = false

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            Text("SXRIPT.ai")
                .font(.largeTitle)
                .foregroundColor(.white)
                .opacity(animate ? 1 : 0.2)
                .scaleEffect(animate ? 1.0 : 0.5)
                .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: animate)
        }
        .onAppear {
            animate = true
            // Simulate 3s animation, then call finish
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                onFinish()
            }
        }
    }
}
 */

final class WelcomeViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        let root = SXRIPTLoadingView {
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
        let webVC = WebViewController()
        if let nav = navigationController {
            nav.setViewControllers([webVC], animated: true)
        } else {
            view.window?.rootViewController = webVC
            view.window?.makeKeyAndVisible()
        }
    }
}
