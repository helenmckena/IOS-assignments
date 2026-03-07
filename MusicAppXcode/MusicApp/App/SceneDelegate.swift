import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        let window = UIWindow(windowScene: windowScene)

        // Create NavigationController and Router, then launch the app
        let navigationController = UINavigationController()
        let router = AppRouter(navigationController: navigationController)
        router.start()

        window.rootViewController = navigationController
        self.window = window
        window.makeKeyAndVisible()
    }
}
