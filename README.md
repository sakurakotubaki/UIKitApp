# UIKit の学び方（このプロジェクト用メモ）

UIKit で「コードだけで画面を作る」「ローカル通知を出す」ための学習の進め方と、公式ドキュメントの読み方をまとめています。

---

## Storyboard を削除したあとにクリーンビルドする理由

Storyboard や XIB をプロジェクトから外すと、Xcode の **Derived Data** に古いビルド成果物やストーリーボードの参照が残り、ビルドエラーや「消したはずの画面が出る」ような不整合が起きることがあります。

- **Product → Clean Build Folder**（Shift + Command + K）でクリーンする  
- それでもおかしいときは **Xcode → Settings → Locations** で Derived Data のフォルダを開き、該当プロジェクトのフォルダを削除してから再ビルドする  

「一度きれいにしてから組み立て直す」と、ルートビューコントローラの差し替え（`SceneDelegate` で `rootViewController` をコードで指定するなど）が確実に反映されます。

---

## このプロジェクトではどう画面を作っているか

1. **エントリ**: `Info.plist` の Scene 設定で `SceneDelegate` が起動する。  
2. **ウィンドウとルート**: `SceneDelegate` の `scene(_:willConnectTo:...)` で `UIWindow` を作り、`rootViewController` に `ViewController()` を代入している（Storyboard は使わない）。  
3. **各画面の中身**: `ViewController` の `viewDidLoad` で `UILabel` / `UIButton` を `addSubview` し、`NSLayoutConstraint`（`NSLayoutAnchor`）でレイアウトしている。

公式の入口としては次を読むと全体像がつかみやすいです。

- [UIViewController](https://developer.apple.com/documentation/uikit/uiviewcontroller) — 画面の単位  
- [UIView](https://developer.apple.com/documentation/uikit/uiview) — `addSubview`、階層  
- [Auto Layout](https://developer.apple.com/documentation/uikit/nslayoutconstraint) / [NSLayoutAnchor](https://developer.apple.com/documentation/uikit/nslayoutanchor) — コードでの制約  

---

## ローカル通知の実装（このリポジトリでの要点）

- **許可**: `UNUserNotificationCenter` の `requestAuthorization(options:)`（アラート・サウンド・バッジなど）。  
- **スケジュール**: `UNMutableNotificationContent` と `UNTimeIntervalNotificationTrigger`（例: 3 秒後）で `UNNotificationRequest` を作り、`add(_:withCompletionHandler:)` で登録。  
- **前面表示**: アプリが前面のときは既定ではバナーが出ないことがあるため、`UNUserNotificationCenterDelegate` の `userNotificationCenter(_:willPresent:withCompletionHandler:)` で `.banner` などを返す（このプロジェクトでは `AppDelegate` で設定）。

詳細は [UserNotifications](https://developer.apple.com/documentation/usernotifications) から `UNUserNotificationCenter` を辿るとよいです。

---

## 学習の進め方（おすすめの順）

1. **用語を一つずつ潰す**  
   「ViewController の `view` とは」「制約とは」「Safe Area とは」を、都度 [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/) と API リファレンスで確認する。  
2. **小さく動かしてから足す**  
   ラベル 1 個 → ボタン 1 個 → タップで表示が変わる、のように段階を分ける（このリポジトリもその最小例から拡張しやすい形）。  
3. **英語キーワードで検索**  
   「`UILabel` programmatic」「`NSLayoutAnchor` Swift」など。日本語記事だけに頼ると情報が古い場合があるため、公式ページの型名で検索する習慣があるとよいです。

---

## ドキュメントの読み方（Apple Developer Documentation）

1. **左のナビで「関連 API」を開く**  
   例: `UILabel` のページの「See Also」やトピック一覧に、フォントやレイアウトまわりが並ぶ。  
2. **サンプルコードに目を通す**  
   多くのページに Swift の断片がある。コピーではなく「どのメソッドがどの順か」だけ追う。  
3. **Deployment Target に注意**  
   新しい API には利用可能 OS のバージョンが書かれている。サポート範囲を決めてから読むと迷いが減ります。  
4. **迷ったら HIG で「何のための UI か」を確認**  
   [Buttons](https://developer.apple.com/design/human-interface-guidelines/buttons) など、部品ごとのガイドがある。

---

## 参考リンク一覧

| 目的 | リンク |
|------|--------|
| UI の考え方 | [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/) |
| UILabel | [UILabel](https://developer.apple.com/documentation/uikit/uilabel) |
| UIButton | [UIButton](https://developer.apple.com/documentation/uikit/uibutton) |
| ローカル通知 | [UserNotifications](https://developer.apple.com/documentation/usernotifications) |
| チュートリアル記事（補助） | [Hacking with Swift](https://www.hackingwithswift.com/) など |

この README は学習メモ用です。プロジェクトのコード（`ViewController.swift`、`SceneDelegate.swift`、`AppDelegate.swift`）とあわせて読むと対応関係が追いやすくなります。
