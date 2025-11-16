import SwiftUI

struct LoginView: View {

    @EnvironmentObject var auth: AuthViewModel

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                // 앱 로고 / 타이틀
                VStack(spacing: 8) {
                    Text("Catch Care")
                        .font(.largeTitle).bold()
                    Text("로그인해서 근무를 시작하세요")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 40)

                // 이메일 입력
                VStack(alignment: .leading, spacing: 8) {
                    Text("이메일")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    TextField("name@example.com", text: $auth.email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled(true)
                        .padding(12)
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)
                }

                // 비밀번호 입력
                VStack(alignment: .leading, spacing: 8) {
                    Text("비밀번호")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    SecureField("비밀번호", text: $auth.password)
                        .padding(12)
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)
                }

                // 에러 메시지
                if let message = auth.errorMessage {
                    Text(message)
                        .font(.caption)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }

                // 버튼 영역
                VStack(spacing: 12) {

                    Button {
                        auth.signIn()
                    } label: {
                        if auth.isLoading {
                            ProgressView()
                                .tint(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                        } else {
                            Text("로그인")
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                        }
                    }
                    .background(Color.blue)
                    .cornerRadius(10)
                    .disabled(auth.isLoading)

                    Button {
                        auth.signUp()
                    } label: {
                        Text("회원가입")
                            .foregroundColor(.blue)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .background(Color(.systemBackground))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.blue.opacity(0.3))
                    )
                    .disabled(auth.isLoading)
                }

                Spacer()
            }
            .padding(.horizontal, 24)
        }
    }
}
