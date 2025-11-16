import SwiftUI

struct MainView: View {

    @EnvironmentObject var auth: AuthViewModel

    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("메인", systemImage: "heart.fill")
                }

            ScheduleView()
                .tabItem {
                    Label("스케줄", systemImage: "calendar")
                }

            SettingsView()
                .tabItem {
                    Label("설정", systemImage: "gearshape")
                }
        }
    }
}
