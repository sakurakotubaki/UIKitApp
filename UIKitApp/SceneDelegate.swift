import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        window = UIWindow(windowScene: windowScene)
        window?.rootViewController = ViewController()
        window?.makeKeyAndVisible()
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
        //--------------------------------
        // システムによってシーンが破棄される際に呼び出されます。
        // この処理は、シーンがバックグラウンドに移行した直後、またはセッションが破棄されたタイミングで発生します。
        // 次回シーンが接続された際に再作成できるような、このシーンに関連付けられたリソースをすべて解放してください。
        // セッション自体が破棄されたとは限らないため、このシーンは後で再接続される可能性があります（セッションの破棄については、代わりに `application:didDiscardSceneSessions` を参照してください）。
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
        // --------------------------------
        // シーンが非アクティブ（inactive）からアクティブ（active）な状態に移行した時に呼び出されます。
        // シーンが非アクティブだった間に一時停止していた（または、まだ開始されていなかった）タスクがあれば、このメソッドを使って再開してください。
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
        // --------------------------------
        // シーンがアクティブ（active）から非アクティブ（inactive）な状態に移行した時に呼び出されます。
        // 一時的な中断（例：着信電話など）が原因で発生する可能性があります。
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
        // --------------------------------
        // シーンがバックグラウンド（background）からフォアグラウンド（foreground）に移行した時に呼び出されます。
        // このメソッドで、バックグラウンドで一時停止していたタスクを再開したり、フォアグラウンドでの表示を更新したりすることができます。
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
        // --------------------------------
        // シーンがフォアグラウンド（foreground）からバックグラウンド（background）に移行した時に呼び出されます。
        // このメソッドで、フォアグラウンドでの表示を保存したり、共有リソースを解放したり、シーンの状態を保存したりすることができます。
    }


}

