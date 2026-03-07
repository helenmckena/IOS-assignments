import Foundation
import AVKit
import Observation

// MARK: - Playback State

enum PlaybackState {
    case idle
    case loading
    case playing
    case paused
    case error(String)
}

// MARK: - Player ViewModel

@Observable
final class PlayerViewModel {

    // MARK: State

    var playbackState: PlaybackState = .idle
    var progress: Double = 0.0          // 0.0 – 1.0
    var currentTime: String = "0:00"
    var duration: String = "0:30"

    // MARK: Properties

    let track: Track

    // MARK: Private

    private var player: AVPlayer?
    private var timeObserver: Any?
    private let previewDuration: Double = 30.0

    // MARK: Init

    init(track: Track) {
        self.track = track
    }

    // MARK: Computed

    var isPlaying: Bool {
        if case .playing = playbackState { return true }
        return false
    }

    // MARK: Public Methods

    /// Toggles between play and pause
    func togglePlayback() {
        switch playbackState {
        case .idle:
            setupAndPlay()
        case .playing:
            pause()
        case .paused:
            resume()
        case .loading, .error:
            break
        }
    }

    /// Cleans up player resources on disappear
    func cleanup() {
        removeTimeObserver()
        player?.pause()
        player = nil
        playbackState = .idle
        progress = 0.0
        currentTime = "0:00"
    }

    // MARK: Private - AVPlayer

    private func setupAndPlay() {
        guard let urlString = track.previewUrl,
              let url = URL(string: urlString) else {
            playbackState = .error("No preview available for this track.")
            return
        }

        playbackState = .loading

        let playerItem = AVPlayerItem(url: url)
        player = AVPlayer(playerItem: playerItem)

        // Observe when item is ready to play
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(playerDidFinishPlaying),
            name: .AVPlayerItemDidPlayToEndTime,
            object: playerItem
        )

        addTimeObserver()
        player?.play()
        playbackState = .playing
    }

    private func pause() {
        player?.pause()
        playbackState = .paused
    }

    private func resume() {
        player?.play()
        playbackState = .playing
    }

    // MARK: Time Observer

    private func addTimeObserver() {
        let interval = CMTime(seconds: 0.5, preferredTimescale: CMTimeScale(NSEC_PER_SEC))
        timeObserver = player?.addPeriodicTimeObserver(forInterval: interval, queue: .main) { [weak self] time in
            guard let self else { return }
            let seconds = CMTimeGetSeconds(time)
            guard seconds.isFinite else { return }
            self.currentTime = self.formatTime(seconds)
            self.progress = min(seconds / self.previewDuration, 1.0)
        }
    }

    private func removeTimeObserver() {
        if let observer = timeObserver {
            player?.removeTimeObserver(observer)
            timeObserver = nil
        }
    }

    @objc private func playerDidFinishPlaying() {
        playbackState = .paused
        progress = 1.0
        currentTime = duration
    }

    // MARK: Helpers

    private func formatTime(_ seconds: Double) -> String {
        let totalSeconds = Int(seconds)
        let m = totalSeconds / 60
        let s = totalSeconds % 60
        return String(format: "%d:%02d", m, s)
    }
}
