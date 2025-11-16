import Foundation
import FirebaseAuth
import Combine

final class AuthViewModel: ObservableObject {

    // 입력 값
    @Published var email: String = ""
    @Published var password: String = ""

    // 상태 값
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var isLoggedIn: Bool = false

    init() {
        // 앱 다시 켰을 때 이미 로그인 돼 있으면 유지
        if Auth.auth().currentUser != nil {
            isLoggedIn = true
        }
    }

    // 이메일 / 비밀번호 로그인
    func signIn() {
        errorMessage = nil

        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "이메일과 비밀번호를 모두 입력해주세요."
            return
        }

        isLoading = true

        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                self?.isLoading = false

                if let error = error {
                    self?.errorMessage = error.localizedDescription
                    self?.isLoggedIn = false
                } else {
                    self?.isLoggedIn = true
                }
            }
        }
    }

    // 이메일 / 비밀번호 회원가입
    func signUp() {
        errorMessage = nil

        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "이메일과 비밀번호를 모두 입력해주세요."
            return
        }

        isLoading = true

        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                self?.isLoading = false

                if let error = error {
                    self?.errorMessage = error.localizedDescription
                    self?.isLoggedIn = false
                } else {
                    self?.isLoggedIn = true
                }
            }
        }
    }

    // 로그아웃
    func signOut() {
        do {
            try Auth.auth().signOut()
            isLoggedIn = false
            email = ""
            password = ""
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
