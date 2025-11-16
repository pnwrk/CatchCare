import SwiftUI

struct ScheduleView: View {
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 16) {
                Text("오늘의 환자 스케줄")
                    .font(.headline)

                // 나중에 리스트로 교체할 자리 – 지금은 더미
                VStack(alignment: .leading, spacing: 8) {
                    Text("301호 김민수 • 09:00 투약, 10:30 혈액검사, 11:00 회진")
                    Text("202호 이영희 • 10:00 드레싱, 13:00 통증 평가")
                }
                .font(.subheadline)

                Spacer()
            }
            .padding()
            .navigationTitle("스케줄")
        }
    }
}
