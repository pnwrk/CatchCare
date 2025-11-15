// WatchConnectivityManager.swift (watchOS)
import Foundation
import WatchConnectivity
import SwiftUI
import Combine

/// iPhone ↔ Watch 통신 담당 매니저 (Watch 쪽)
final class WatchConnectivityManager: NSObject, ObservableObject {
    static let shared = WatchConnectivityManager()

    @Published var lastMessage: String = "아직 받은 메시지가 없습니다."

    private override init() {
        super.init()
        activateSession()
    }

    private func activateSession() {
        guard WCSession.isSupported() else {
            print("⌚️ [Watch] WCSession is not supported")
            return
        }
        let session = WCSession.default
        session.delegate = self
        session.activate()
        print("⌚️ [Watch] WCSession activate 호출")
    }

    /// 아이폰으로 텍스트 전송
    func sendToPhone(text: String) {
        let session = WCSession.default
        let payload: [String: Any] = ["text": text]

        // watchOS에서는 isPaired / isWatchAppInstalled 없음 → isReachable만 로그
        print("⌚️ [Watch] isReachable = \(session.isReachable)")

        if session.isReachable {
            session.sendMessage(payload, replyHandler: nil) { error in
                print("⌚️ [Watch] sendMessage error:", error.localizedDescription)
            }
        } else {
            // reachable 아니어도 컨텍스트로 보내둠 (나중에라도 전달)
            do {
                try session.updateApplicationContext(payload)
                print("⌚️ [Watch] updateApplicationContext 보냄")
            } catch {
                print("⌚️ [Watch] updateApplicationContext error:", error.localizedDescription)
            }
        }
    }
}

// MARK: - WCSessionDelegate (watchOS)
extension WatchConnectivityManager: WCSessionDelegate {
    func session(
        _ session: WCSession,
        activationDidCompleteWith activationState: WCSessionActivationState,
        error: Error?
    ) {
        if let error = error {
            print("⌚️ [Watch] activation error:", error.localizedDescription)
        } else {
            print("⌚️ [Watch] activated with state:", activationState.rawValue)
        }
    }

    /// 아이폰에서 sendMessage로 보낸 메시지 수신
    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        if let text = message["text"] as? String {
            DispatchQueue.main.async {
                self.lastMessage = text
            }
            print("⌚️ [Watch] didReceiveMessage:", text)
        }
    }

    /// 아이폰에서 updateApplicationContext로 보낸 데이터 수신
    func session(_ session: WCSession, didReceiveApplicationContext applicationContext: [String : Any]) {
        if let text = applicationContext["text"] as? String {
            DispatchQueue.main.async {
                self.lastMessage = text
            }
            print("⌚️ [Watch] didReceiveApplicationContext:", text)
        }
    }
}
