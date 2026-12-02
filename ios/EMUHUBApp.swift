import SwiftUI

@main
struct EMUHubApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct Console: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let category: String
}

struct ContentView: View {
    @State private var search = ""

    let consoles = [
        Console(name: "PlayStation 1", icon: "gamecontroller.fill", category: "Sony"),
        Console(name: "PlayStation 2", icon: "gamecontroller.fill", category: "Sony"),
        Console(name: "PlayStation 3", icon: "gamecontroller.fill", category: "Sony"),
        Console(name: "PlayStation 4", icon: "gamecontroller.fill", category: "Sony"),
        Console(name: "PSP", icon: "gamecontroller.fill", category: "Sony"),
        Console(name: "PS Vita", icon: "gamecontroller.fill", category: "Sony"),
        Console(name: "Xbox", icon: "xbox.logo", category: "Microsoft"),
        Console(name: "Xbox 360", icon: "xbox.logo", category: "Microsoft"),
        Console(name: "Nintendo DS", icon: "gameboy", category: "Nintendo"),
        Console(name: "Nintendo 3DS", icon: "gameboy", category: "Nintendo"),
        Console(name: "Nintendo Switch", icon: "gamecontroller.fill", category: "Nintendo")
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading) {
                            Text("EMU HUB")
                                .font(.system(size: 34, weight: .black))
                                .foregroundStyle(.red)

                            Text("ALL-IN-ONE GAMING HUB")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }

                        TextField("ค้นหาเครื่องเล่นเกม...", text: $search)
                            .padding()
                            .background(Color.white.opacity(0.08))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .foregroundStyle(.white)

                        Text("EMULATOR CENTER")
                            .font(.headline)
                            .foregroundStyle(.white)

                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 14) {
                            ForEach(consoles.filter {
                                search.isEmpty ||
                                $0.name.localizedCaseInsensitiveContains(search)
                            }) { console in
                                VStack(alignment: .leading, spacing: 12) {
                                    Image(systemName: console.icon)
                                        .font(.system(size: 30))
                                        .foregroundStyle(.red)

                                    Text(console.name)
                                        .font(.headline)
                                        .foregroundStyle(.white)

                                    Text(console.category)
                                        .font(.caption)
                                        .foregroundStyle(.gray)

                                    Text("ดูรายละเอียด")
                                        .font(.caption.bold())
                                        .foregroundStyle(.red)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(Color.white.opacity(0.07))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                            }
                        }
                    }
                    .padding()
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }
}
