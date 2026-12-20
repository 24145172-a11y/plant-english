import SwiftUI

@main
struct PlantEnglishApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("🌱 Plant English")
                .font(.largeTitle.bold())
            Text("Từ vựng tiếng Anh chuyên ngành Bảo vệ thực vật")
                .multilineTextAlignment(.center)
            Text("Widget Từ vựng mỗi ngày")
                .font(.headline)
            Text("Thêm tiện ích Plant English từ thư viện Widget sau khi cài ứng dụng iOS.")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
