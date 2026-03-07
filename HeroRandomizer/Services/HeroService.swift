import Foundation

// MARK: - HeroService
/// Networking layer: URLSession calls, JSON decoding.
/// Keeps ViewModel clean from low-level networking details.
struct HeroService {

    private static let baseURL = "https://akabab.github.io/superhero-api/api"

    /// Cache of Marvel hero IDs so we only fetch /all.json once
    private static var marvelHeroIDs: [Int] = []

    /// Fetches a random Marvel hero.
    /// On first call, loads /all.json and caches Marvel hero IDs.
    static func fetchRandomMarvelHero() async throws -> Hero {
        // Load and cache Marvel IDs on first call
        if marvelHeroIDs.isEmpty {
            marvelHeroIDs = try await fetchMarvelHeroIDs()
        }

        guard let randomID = marvelHeroIDs.randomElement() else {
            throw URLError(.cannotFindHost)
        }

        guard let url = URL(string: "\(baseURL)/id/\(randomID).json") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(Hero.self, from: data)
    }

    /// Loads /all.json and returns IDs of Marvel Comics heroes only
    private static func fetchMarvelHeroIDs() async throws -> [Int] {
        guard let url = URL(string: "\(baseURL)/all.json") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let allHeroes = try JSONDecoder().decode([Hero].self, from: data)
        return allHeroes
            .filter { $0.biography.publisher == "Marvel Comics" }
            .map { $0.id }
    }
}
