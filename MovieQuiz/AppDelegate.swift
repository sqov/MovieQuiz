import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var window: UIWindow?
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        window = UIWindow()
        let movieQuizViewController = MovieQuizViewController()
        window?.rootViewController = movieQuizViewController
        window?.makeKeyAndVisible()
        return true
    }
}
