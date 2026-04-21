import UIKit
import UserNotifications

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        UNUserNotificationCenter.current().delegate = self
        return true
    }

    // MARK: UISceneSession Lifecycle
    // --------------------------------
    // シーンセッションのライフサイクルを管理するメソッド。
    // シーンセッションは、アプリが起動されたときに作成され、アプリが終了されるまで存続します。
    // シーンセッションは、アプリが起動されたときに作成され、アプリが終了されるまで存続します。

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        // --------------------------------
        // 新しいシーンセッションが作成されたときに呼び出されます。
        // このメソッドで、新しいシーンセッションを作成するための設定を返します。
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
        // --------------------------------
        // シーンセッションが破棄されたときに呼び出されます。
        // このメソッドで、破棄されたシーンセッションに関連付けられたリソースを解放します。
        // シーンセッションが破棄されたときに呼び出されます。
        // このメソッドで、破棄されたシーンセッションに関連付けられたリソースを解放します。
    }

}

extension AppDelegate: UNUserNotificationCenterDelegate {
    // --------------------------------
    // ユーザー通知センターのデリゲートメソッド。
    // ユーザー通知センターは、ユーザーに通知を表示するためのセンターです。
    // ユーザー通知センターは、ユーザーに通知を表示するためのセンターです。
    /// アプリが前面のときもバナー・サウンドで通知を表示する。
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.banner, .sound])
    }
}

