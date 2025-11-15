// ConnectivityManager.swift (iOS)
import Foundation
import WatchConnectivity
import SwiftUI
import Combine

/// iPhone ↔ Watch 통신 담당 매니저 (iOS 쪽)
final class ConnectivityManager: NSObject, ObservableObject {
    static let shared = ConnectivityManager()

    @Published var lastMessage: String = "아직 받은 메시지가 없습니다."

    private override init() {
        super.init()
        activateSession()
    }

    private func activateSession() {
        guard WCSession.isSupported() else {
            print("📱 [iPhone] WCSession is not supported")
            return
        }
        let session = WCSession.default
        session.delegate = self
        session.activate()
        print("📱 [iPhone] WCSession activate 호출")
    }

    /// 워치로 텍스트 전송
    func sendToWatch(text: String) {
        let session = WCSession.default
        let payload: [String: Any] = ["text": text]

        print("📱 [iPhone] isPaired=\(session.isPaired), isWatchAppInstalled=\(session.isWatchAppInstalled), isReachable=\(session.isReachable)")

        if session.isReachable {
            session.sendMessage(payload, replyHandler: nil) { error in
                print("📱 [iPhone] sendMessage error:", error.localizedDescription)
            }
        } else {
            do {
                try session.updateApplicationContext(payload)
                print("📱 [iPhone] updateApplicationContext 보냄")
            } catch {
                print("📱 [iPhone] updateApplicationContext error:", error.localizedDescription)
            }
        }
    }
}

// MARK: - WCSessionDelegate (iOS)
extension ConnectivityManager: WCSessionDelegate {
    func session(
        _ session: WCSession,
        activationDidCompleteWith activationState: WCSessionActivationState,
        error: Error?
    ) {
        if let error = error {
            print("📱 [iPhone] activation error:", error.localizedDescription)
        } else {
            print("📱 [iPhone] activated with state:", activationState.rawValue)
        }
    }

    // iOS 전용
    func sessionDidBecomeInactive(_ session: WCSession) { }
    func sessionDidDeactivate(_ session: WCSession) {
        session.activate()
    }

    /// 워치에서 sendMessage로 보낸 메시지 수신
    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        if let text = message["text"] as? String {
            DispatchQueue.main.async {
                self.lastMessage = text
            }
            print("📱 [iPhone] didReceiveMessage:", text)
        }
    }

    /// 워치에서 updateApplicationContext로 보낸 데이터 수신
    func session(_ session: WCSession, didReceiveApplicationContext applicationContext: [String : Any]) {
        if let text = applicationContext["text"] as? String {
            DispatchQueue.main.async {
                self.lastMessage = text
            }
            print("📱 [iPhone] didReceiveApplicationContext:", text)
        }
    }
}
