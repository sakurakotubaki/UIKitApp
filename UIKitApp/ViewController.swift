import UIKit
import UserNotifications

/// コードのみで UILabel / UIButton を配置し、タップで 3 秒後のローカル通知をスケジュールするサンプル。
class ViewController: UIViewController {

    private let messageLabel: UILabel = {
        let label = UILabel()
        label.text = "ボタンをタップすると 3 秒後に通知します"
        label.textAlignment = .center
        label.numberOfLines = 0
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let actionButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "3秒後に通知"
        config.cornerStyle = .medium
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        requestNotificationAuthorizationIfNeeded()

        view.addSubview(messageLabel)
        view.addSubview(actionButton)

        NSLayoutConstraint.activate([
            messageLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            messageLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),
            messageLabel.leadingAnchor.constraint(greaterThanOrEqualTo: view.layoutMarginsGuide.leadingAnchor),
            messageLabel.trailingAnchor.constraint(lessThanOrEqualTo: view.layoutMarginsGuide.trailingAnchor),

            actionButton.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: 24),
            actionButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])

        actionButton.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
    }

    private func requestNotificationAuthorizationIfNeeded() {
        let center = UNUserNotificationCenter.current()
        center.getNotificationSettings { settings in
            guard settings.authorizationStatus == .notDetermined else { return }
            center.requestAuthorization(options: [.alert, .sound, .badge]) { _, _ in }
        }
    }

    @objc private func buttonTapped() {
        UNUserNotificationCenter.current().getNotificationSettings { [weak self] settings in
            guard let self else { return }
            switch settings.authorizationStatus {
            case .authorized, .provisional, .ephemeral:
                self.scheduleNotificationInThreeSeconds()
            case .denied:
                DispatchQueue.main.async {
                    self.messageLabel.text = "通知がオフです。設定アプリから許可してください。"
                }
            case .notDetermined:
                UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
                    DispatchQueue.main.async {
                        if granted {
                            self.scheduleNotificationInThreeSeconds()
                        } else {
                            self.messageLabel.text = "通知の許可が必要です。"
                        }
                    }
                }
            @unknown default:
                DispatchQueue.main.async {
                    self.messageLabel.text = "通知をスケジュールできませんでした。"
                }
            }
        }
    }

    private func scheduleNotificationInThreeSeconds() {
        let content = UNMutableNotificationContent()
        content.title = "ローカル通知"
        content.body = "ボタンから 3 秒後に届きました。"
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 3, repeats: false)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { [weak self] error in
            DispatchQueue.main.async {
                if error != nil {
                    self?.messageLabel.text = "通知の登録に失敗しました。"
                } else {
                    self?.messageLabel.text = "約 3 秒後に通知します（バックグラウンドでも届きます）"
                }
            }
        }
    }
}
