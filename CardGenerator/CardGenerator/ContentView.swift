import SwiftUI

struct ContentView: View {
    let itemNames = [
        "Shadow Fight",
        "Minecraft",
        "Subway Surfers",
        "Brawl Stars",
        "Plants vs. Zombies",
        "Fruit Ninja Classic"
    ]
    
    let itemIcons = [
        "gamecontroller.fill",
        "cube.fill",
        "tram.fill",
        "star.fill",
        "leaf.fill",
        "applelogo"
    ]
    
    let itemDescriptions = [
        "Epic fantasy with a huge open world and interesting quests",
        "Endless possibilities for creativity and survival in a cubic world",
        "Criminal story in a city where you can do whatever you want",
        "Adventures of Link in the fantastic world of Hyrule",
        "Futuristic city ruled by technology and implants",
        "Life of a cowboy in the Wild West with incredible graphics"
    ]
    
    let itemRatings = [
        5,
        4,
        5,
        5,
        3,
        4
    ]
    
    @State private var currentIndex = 0
    @State private var tapCount = 0
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    .purple.opacity(0.9),
                    .blue.opacity(0.5)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Image(systemName: itemIcons[currentIndex])
                    .font(.system(size: 120))
                    .foregroundColor(.white)
                    .padding(.top, 30)
                
                Text(itemNames[currentIndex])
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.white)
                
                Text(itemDescriptions[currentIndex])
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 0.2)
                    .foregroundColor(.white.opacity(0.9))
                
                Divider()
                    .background(.white)
                    .padding(.horizontal, 20)
                
                VStack(spacing: 8) {
                    Text("Рейтинг:")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    HStack(spacing: 4) {
                        ForEach(1...5, id: \.self) { star in
                            Image(systemName: star <= itemRatings[currentIndex] ? "star.fill" : "star")
                                .foregroundColor(.yellow)
                                .font(.title2)
                        }
                    }
                }
                
                Spacer()
                
                Button("Surprise Me!") {
                    var newIndex: Int
                    repeat {
                        newIndex = Int.random(in: 0..<itemNames.count)
                    } while newIndex == currentIndex
                    
                    currentIndex = newIndex
                    tapCount += 1
                }
                .buttonStyle(.borderedProminent)
                .tint(.white)
                .foregroundColor(.purple)
                .controlSize(.large)
                
                Text("Игр исследовано: \(tapCount)")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.bottom, 30)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
