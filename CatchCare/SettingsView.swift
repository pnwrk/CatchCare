import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var auth: AuthViewModel

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("계정")) {
                    if !auth.email.isEmpty {
                        HStack {
                            Text("현재 계정")
                            Spacer()
                            Text(auth.email)
                                .foregroundColor(.secondary)
                        }
                    }

                    Button(role: .destructive) {
                        auth.signOut()
                    } label: {
                        Text("로그아웃")
                    }
                }

                Section(header: Text("스마트워치 연동")) {
                    NavigationLink("워치 연결 상태") {
                        VStack(spacing: 12) {
                            Text("워치 연동 화면 (v1 placeholder)")
                                .font(.headline)
                            Text("나중에 실제 워치 상태 / 페어링 정보를 여기서 보여주면 됩니다.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding()
                    }
                }

                Section(header: Text("알림 설정")) {
                    Toggle("CODE BLUE 알림", isOn: .constant(true))
                    Toggle("호출벨 알림", isOn: .constant(true))
                    Toggle("투약 알림", isOn: .constant(true))
                }
            }
            .navigationTitle("설정")
        }
    }
}
