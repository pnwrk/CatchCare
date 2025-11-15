import SwiftUI

@main
struct CatchCareApp: App {

    init() {
        // 앱이 시작될 때 바로 세션 활성화
        _ = ConnectivityManager.shared
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
