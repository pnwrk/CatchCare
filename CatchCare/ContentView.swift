import SwiftUI

struct ContentView: View {
    // 통신 매니저를 관찰
    @StateObject private var connectivity = ConnectivityManager.shared

    var body: some View {
        VStack(spacing: 24) {
            Text("CatchCare (iPhone)")
                .font(.title)
                .padding(.top, 40)

            Button("워치로 메시지 보내기") {
                let text = "아이폰에서 보냈어요: \(Date().formatted(date: .omitted, time: .standard))"
                connectivity.sendToWatch(text: text)
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(12)

            VStack(spacing: 8) {
                Text("워치에서 받은 메시지")
                    .font(.headline)
                Text(connectivity.lastMessage)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
