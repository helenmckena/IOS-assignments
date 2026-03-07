import Foundation
import Observation

// MARK: - Tracks ViewModel

@Observable
final class TracksViewModel {

    // MARK: State

    var tracks: [Track] = []
    var isLoading: Bool = false
    var errorMessage: String? = nil

    // MARK: Properties

    let album: Album

    // MARK: Private

    private let service: MusicService

    // MARK: Init

    init(album: Album, service: MusicService = .shared) {
        self.album = album
        self.service = service
    }

    // MARK: Public Methods

    /// Fetches all tracks for the selected album
    func loadTracks() async {
        isLoading = true
        errorMessage = nil

        do {
            let results = try await service.fetchTracks(for: album.id)
            self.tracks = results
        } catch {
            self.errorMessage = error.localizedDescription
            self.tracks = []
        }

        isLoading = false
    }
}
