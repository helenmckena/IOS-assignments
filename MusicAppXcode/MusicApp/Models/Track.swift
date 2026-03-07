import Foundation

// MARK: - Track Model

struct Track: Identifiable, Hashable {
    let id: Int
    let name: String
    let artist: String
    let albumName: String
    let trackNumber: Int
    let durationMillis: Int
    let previewUrl: String?
    let artworkUrl: String

    /// Duration formatted as mm:ss
    var formattedDuration: String {
        guard durationMillis > 0 else { return "--:--" }
        let totalSeconds = durationMillis / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    /// HD artwork URL — replaces 100x100 with 600x600
    var hdArtworkUrl: String {
        artworkUrl.replacingOccurrences(of: "100x100bb", with: "600x600bb")
    }

    init(from result: ITunesResult) {
        self.id = result.trackId ?? 0
        self.name = result.trackName ?? "Unknown Track"
        self.artist = result.artistName ?? "Unknown Artist"
        self.albumName = result.collectionName ?? "Unknown Album"
        self.trackNumber = result.trackNumber ?? 0
        self.durationMillis = result.trackTimeMillis ?? 0
        self.previewUrl = result.previewUrl
        self.artworkUrl = result.artworkUrl100 ?? ""
    }
}
