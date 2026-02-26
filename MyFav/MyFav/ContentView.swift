import SwiftUI

struct FavoriteItem: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let emoji: String
    var isFavorite: Bool = false
}

struct ContentView: View {
    @State private var movies: [FavoriteItem] = [
        FavoriteItem(title: "Harry Potter and the Philisopher's Stone️️️️️️️", subtitle: "Fantasy, 2001", emoji: "️️️️🧙"),
        FavoriteItem(title: "Harry Potter and the Chamber of Secrets", subtitle: "Fantasy, 2002", emoji: "🐍"),
        FavoriteItem(title: "Harry Potter and the Prisoner of Azkaban", subtitle: "Fantasy, 2004", emoji: "🐺"),
        FavoriteItem(title: "Harry Potter and the Goblet of Fire", subtitle: "Fantasy, 2005", emoji: "🏆"),
        FavoriteItem(title: "Harry Potter and the Order of the Phoenix", subtitle: "Fantasy, 2007", emoji: "🐦‍🔥"),
        FavoriteItem(title: "Harry Potter and the Half-Blood Prince", subtitle: "Fantasy, 2009", emoji: "🤴"),
        FavoriteItem(title: "Harry Potter and the Deathly Hallows", subtitle: "Fantasy, 2010", emoji: "⚡"),
        FavoriteItem(title: "The Lord of the Ring", subtitle: "Fantasy, 2001", emoji: "💍"),
        FavoriteItem(title: "Game of Thrones", subtitle: "Fantasy, Drama, 2011", emoji: "🐉"),
        FavoriteItem(title: "Black Swan", subtitle: "Psychological thriller, 2010", emoji: "🦢")
    ]
    
    @State private var music: [FavoriteItem] = [
        FavoriteItem(title: "Қайран көңіл-ай", subtitle: "Батырхан Шукенов, 2002", emoji: "🎤"),
        FavoriteItem(title: "Mahabbatym", subtitle: "Moldanazar, 2018", emoji: "🫀"),
        FavoriteItem(title: "The Great Gig in the Sky", subtitle: "Pink Floyd, 1973", emoji: "🌈"),
        FavoriteItem(title: "cпутник", subtitle: "M'Dee, 2026", emoji: "🛰️"),
        FavoriteItem(title: "Empire State of Mind", subtitle: "Jay-Z&Alicia Keys, 2009", emoji: "🗽"),
        FavoriteItem(title: "Genie In a Bottle", subtitle: "Christina Aguilera, 1999", emoji: "🧞‍♀️"),
        FavoriteItem(title: "Gimme! Gimme! Gimme!", subtitle: "ABBA, 1979", emoji: "🌙"),
        FavoriteItem(title: "Runaway", subtitle: "Kanye West, 2010", emoji: "🎹"),
        FavoriteItem(title: "Angel", subtitle: "Massive Attack, Horace Andy, 1998", emoji: "🎸"),
        FavoriteItem(title: "Blood Sweat & Tears", subtitle: "BTS, 2016", emoji: "🩸")
    ]
    
    @State private var games: [FavoriteItem] = [
        FavoriteItem(title: "Mobile Legends: Bang Bang", subtitle: "MOBA, 2016", emoji: "⚔️"),
        FavoriteItem(title: "Minecraft", subtitle: "Sandbox, 2011", emoji: "⛏️"),
        FavoriteItem(title: "PUBG Mobile", subtitle: "Battle Royale, 2018", emoji: "🔫"),
        FavoriteItem(title: "Genshin Impact", subtitle: "Action RPG, 2020", emoji: "🪄"),
        FavoriteItem(title: "Дурак", subtitle: "Card Game, 2019", emoji: "🃏"),
        FavoriteItem(title: "Tom", subtitle: "Endless Runner, 2014", emoji: "🐈‍⬛"),
        FavoriteItem(title: "Brawl Stars", subtitle: "MOBA, 2018", emoji: "⚔️"),
        FavoriteItem(title: "Subway Surfers", subtitle: "Endless Runner, 2012", emoji: "🚆"),
        FavoriteItem(title: "Roblox", subtitle: "Sandbox, 2006", emoji: "🎲"),
        FavoriteItem(title: "The Sims FreePlay", subtitle: "Simulation, 2011", emoji: "🏠")
    ]
    
    @State private var food: [FavoriteItem] = [
        FavoriteItem(title: "Pizza", subtitle: "Italian, Fast Food", emoji: "🍕"),
        FavoriteItem(title: "Sushi", subtitle: "Japanese, Seafood", emoji: "🍣"),
        FavoriteItem(title: "Burger", subtitle: "American, Fast Food", emoji: "🍔"),
        FavoriteItem(title: "Pasta", subtitle: "Italian, Pasta", emoji: "🍝"),
        FavoriteItem(title: "Tacos", subtitle: "Mexican, Street Food", emoji: "🌮"),
        FavoriteItem(title: "Ramen", subtitle: "Japanese, Noodles", emoji: "🍜"),
        FavoriteItem(title: "Ice Cream", subtitle: "Dessert, Sweet", emoji: "🍦"),
        FavoriteItem(title: "Chocolate", subtitle: "Dessert, Sweet", emoji: "🍫"),
        FavoriteItem(title: "Steak", subtitle: "American, Meat", emoji: "🥩"),
        FavoriteItem(title: "Pad Thai", subtitle: "Thai, Noodles", emoji: "🍜")
    ]
    
    @State private var showFavoritesOnly = false
    
    var filteredMovies: [FavoriteItem] {
        showFavoritesOnly ? movies.filter { $0.isFavorite } : movies
    }
    
    var filteredMusic: [FavoriteItem] {
        showFavoritesOnly ? music.filter { $0.isFavorite } : music
    }
    
    var filteredGames: [FavoriteItem] {
        showFavoritesOnly ? games.filter { $0.isFavorite } : games
    }
    
    var filteredFood: [FavoriteItem] {
        showFavoritesOnly ? food.filter { $0.isFavorite } : food
    }
    
    var totalFavorites: Int {
        movies.filter { $0.isFavorite }.count +
        music.filter { $0.isFavorite }.count +
        games.filter { $0.isFavorite }.count +
        food.filter { $0.isFavorite }.count
    }
    
    var body: some View {
        NavigationStack {
            List {
                Toggle("Show Favorites Only", isOn: $showFavoritesOnly)
                    .toggleStyle(.switch)
                    .padding(.vertical, 4)
                
                if !filteredMovies.isEmpty {
                    Section("Movies 🎬") {
                        ForEach(filteredMovies.indices, id: \.self) { index in
                            let movieIndex = movies.firstIndex(where: { $0.id == filteredMovies[index].id })!
                            FavoriteRow(item: $movies[movieIndex])
                        }
                    }
                }
                
                if !filteredMusic.isEmpty {
                    Section("Music 🎵") {
                        ForEach(filteredMusic.indices, id: \.self) { index in
                            let musicIndex = music.firstIndex(where: { $0.id == filteredMusic[index].id })!
                            FavoriteRow(item: $music[musicIndex])
                        }
                    }
                }
                
                if !filteredGames.isEmpty {
                    Section("Games 🎮") {
                        ForEach(filteredGames.indices, id: \.self) { index in
                            let gameIndex = games.firstIndex(where: { $0.id == filteredGames[index].id })!
                            FavoriteRow(item: $games[gameIndex])
                        }
                    }
                }
                
                if !filteredFood.isEmpty {
                    Section("Food 🍽️") {
                        ForEach(filteredFood.indices, id: \.self) { index in
                            let foodIndex = food.firstIndex(where: { $0.id == filteredFood[index].id })!
                            FavoriteRow(item: $food[foodIndex])
                        }
                    }
                }
                
                Section {
                    HStack {
                        Spacer()
                        Text("\(totalFavorites) favorites in your list")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                    .listRowBackground(Color.clear)
                }
            }
            .navigationTitle("My Favorites")
            .listStyle(.insetGrouped)
        }
    }
}

struct FavoriteRow: View {
    @Binding var item: FavoriteItem
    
    var body: some View {
        HStack(spacing: 15) {
            Text(item.emoji)
                .font(.largeTitle)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.headline)
                
                Text(item.subtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Button(action: {
                item.isFavorite.toggle()
            }) {
                Image(systemName: item.isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(.red)
                    .font(.title2)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}
