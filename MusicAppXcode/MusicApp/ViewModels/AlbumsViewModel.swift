import Foundation
import Observation

// MARK: - Albums ViewModel

@Observable
final class AlbumsViewModel {

    // MARK: State

    var albums: [Album] = []
    var isLoading: Bool = false
    var errorMessage: String? = nil
    var searchText: String = ""

    // MARK: Private

    private let service: MusicService
    private var searchTask: Task<Void, Never>?

    private let defaultQueries = [
        "Taylor Swift", "The Beatles", "Drake",
        "Billie Eilish", "Kendrick Lamar"
    ]

    // MARK: Init

    init(service: MusicService = .shared) {
        self.service = service
    }

    // MARK: Public Methods

    /// Loads albums on first appearance using default search terms
    func loadDefaultAlbums() async {
        guard albums.isEmpty else { return }
        await search(query: defaultQueries.randomElement() ?? "Taylor Swift")
    }

    /// Searches albums for the given query
    func search(query: String) async {
        guard !query.trimmingCharacters(in: .whitespaces).isEmpty else { return }

        isLoading = true
        errorMessage = nil

        do {
            let results = try await service.searchAlbums(query: query)
            self.albums = results
        } catch {
            self.errorMessage = error.localizedDescription
            self.albums = []
        }

        isLoading = false
    }

    /// Called when user commits a search (presses return)
    func performSearch() {
        let query = searchText.trimmingCharacters(in: .whitespaces)
        guard !query.isEmpty else { return }

        searchTask?.cancel()
        searchTask = Task {
            await search(query: query)
        }
    }
}
