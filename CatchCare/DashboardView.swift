import SwiftUI

struct DashboardView: View {
    // 근무 상태 (임시 로컬 상태)
    @State private var isWorking: Bool = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {

                    // 1) 근무 상태 표시
                    HStack(spacing: 8) {
                        Circle()
                            .fill(isWorking ? Color.green : Color.red)
                            .frame(width: 12, height: 12)

                        Text(isWorking ? "근무 상태: 🟢 근무 중" : "근무 상태: 🔴 퇴근")
                            .font(.headline)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    // 2) 출근 / 퇴근 버튼
                    HStack(spacing: 16) {
                        Button {
                            isWorking = true
                        } label: {
                            Text("출근하기")
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                        }
                        .background(Color.green.opacity(0.15))
                        .foregroundColor(.green)
                        .cornerRadius(10)

                        Button {
                            isWorking = false
                        } label: {
                            Text("퇴근하기")
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                        }
                        .background(Color.red.opacity(0.12))
                        .foregroundColor(.red)
                        .cornerRadius(10)
                    }

                    // 3) 실시간 알림 섹션 (지금은 더미 UI만)
                    VStack(alignment: .leading, spacing: 12) {
                        Text("실시간 알림")
                            .font(.headline)

                        Text("현재 활성 알림이 없습니다.")
                            .foregroundColor(.secondary)
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Catch Care")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}
