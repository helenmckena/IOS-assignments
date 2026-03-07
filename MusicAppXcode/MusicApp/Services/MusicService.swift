import Foundation

// MARK: - Music Service Errors

enum MusicServiceError: LocalizedError {
    case invalidURL
    case networkError(Error)
    case decodingError(Error)
    case noResults

    var errorDescription: String? {
        switch self {
        case .invalidURL:       return "Invalid URL"
        case .networkError(let e): return "Network error: \(e.localizedDescription)"
        case .decodingError(let e): return "Decoding error: \(e.localizedDescription)"
        case .noResults:        return "No results found"
        }
    }
}

// MARK: - Music Service

final class MusicService {

    static let shared = MusicService()
    private init() {}

    private let session = URLSession.shared

    // MARK: - Search Albums

    /// Fetches albums matching the given query from the iTunes Search API
    func searchAlbums(query: String) async throws -> [Album] {
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        let urlString = "https://itunes.apple.com/search?term=\(encodedQuery)&entity=album&limit=25"

        guard let url = URL(string: urlString) else {
            throw MusicServiceError.invalidURL
        }

        let data: Data
        do {
            let (responseData, _) = try await session.data(from: url)
            data = responseData
        } catch {
            throw MusicServiceError.networkError(error)
        }

        do {
            let response = try JSONDecoder().decode(ITunesResponse.self, from: data)
            let albums = response.results
                .filter { $0.wrapperType == "collection" }
                .map { Album(from: $0) }

            if albums.isEmpty { throw MusicServiceError.noResults }
            return albums
        } catch let error as MusicServiceError {
            throw error
        } catch {
            throw MusicServiceError.decodingError(error)
        }
    }

    // MARK: - Fetch Tracks

    /// Fetches all tracks for a given album ID from the iTunes Lookup API
    func fetchTracks(for albumId: Int) async throws -> [Track] {
        let urlString = "https://itunes.apple.com/lookup?id=\(albumId)&entity=song"

        guard let url = URL(string: urlString) else {
            throw MusicServiceError.invalidURL
        }

        let data: Data
        do {
            let (responseData, _) = try await session.data(from: url)
            data = responseData
        } catch {
            throw MusicServiceError.networkError(error)
        }

        do {
            let response = try JSONDecoder().decode(ITunesResponse.self, from: data)
            // The first result is the album itself (wrapperType: "collection"), skip it
            let tracks = response.results
                .filter { $0.wrapperType == "track" && $0.kind == "song" }
                .map { Track(from: $0) }
                .sorted { $0.trackNumber < $1.trackNumber }

            if tracks.isEmpty { throw MusicServiceError.noResults }
            return tracks
        } catch let error as MusicServiceError {
            throw error
        } catch {
            throw MusicServiceError.decodingError(error)
        }
    }
}
