import SwiftUI

struct ContentView: View {
    @StateObject private var connectivity = WatchConnectivityManager.shared

    var body: some View {
        VStack(spacing: 12) {
            Text("CatchCare (Watch)")
                .font(.headline)

            Button("아이폰으로 보내기") {
                let text = "워치에서 보냈어요: \(Date().formatted(date: .omitted, time: .standard))"
                connectivity.sendToPhone(text: text)
            }
            .padding(6)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)

            Text("아이폰에서 받은 메시지:")
                .font(.caption2)
                .multilineTextAlignment(.center)

            Text(connectivity.lastMessage)
                .font(.caption2)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
