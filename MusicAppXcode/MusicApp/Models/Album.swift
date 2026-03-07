import Foundation

// MARK: - iTunes Search Response

struct ITunesResponse: Codable {
    let resultCount: Int
    let results: [ITunesResult]
}

struct ITunesResult: Codable {
    let wrapperType: String?
    let collectionId: Int?
    let collectionName: String?
    let artistName: String?
    let artworkUrl100: String?
    let trackCount: Int?
    let releaseDate: String?
    let trackId: Int?
    let trackName: String?
    let trackNumber: Int?
    let trackTimeMillis: Int?
    let previewUrl: String?
    let kind: String?
}

// MARK: - Album Model

struct Album: Identifiable, Hashable {
    let id: Int
    let name: String
    let artist: String
    let artworkUrl: String
    let trackCount: Int
    let releaseDate: String

    /// HD artwork URL — replaces 100x100 with 600x600
    var hdArtworkUrl: String {
        artworkUrl.replacingOccurrences(of: "100x100bb", with: "600x600bb")
    }

    /// Extracts the year from ISO 8601 releaseDate string
    var year: String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]
        if let date = formatter.date(from: releaseDate) {
            let calendar = Calendar.current
            return String(calendar.component(.year, from: date))
        }
        return String(releaseDate.prefix(4))
    }

    init(from result: ITunesResult) {
        self.id = result.collectionId ?? 0
        self.name = result.collectionName ?? "Unknown Album"
        self.artist = result.artistName ?? "Unknown Artist"
        self.artworkUrl = result.artworkUrl100 ?? ""
        self.trackCount = result.trackCount ?? 0
        self.releaseDate = result.releaseDate ?? ""
    }
}
