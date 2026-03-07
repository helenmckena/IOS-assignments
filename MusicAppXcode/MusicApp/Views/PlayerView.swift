import SwiftUI

// MARK: - Player View (Screen 3)

struct PlayerView: View {

    // MARK: Properties

    @State var viewModel: PlayerViewModel

    // MARK: Body

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer(minLength: 20)

                // MARK: Album Artwork
                artworkView

                // MARK: Track Info
                trackInfoView

                // MARK: Progress Bar
                progressView

                // MARK: Playback Controls
                controlsView

                Spacer(minLength: 20)
            }
            .padding(.horizontal, 32)
        }
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            viewModel.cleanup()
        }
    }

    // MARK: Artwork

    private var artworkView: some View {
        AsyncImage(url: URL(string: viewModel.track.hdArtworkUrl)) { phase in
            switch phase {
            case .empty:
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.secondary.opacity(0.2))
                    .overlay(ProgressView())
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            case .failure:
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            colors: [.pink.opacity(0.6), .purple.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        Image(systemName: "music.note")
                            .font(.system(size: 60))
                            .foregroundStyle(.white)
                    )
            @unknown default:
                EmptyView()
            }
        }
        .frame(maxWidth: .infinity)
        .aspectRatio(1, contentMode: .fit)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.3), radius: 30, x: 0, y: 15)
        .scaleEffect(viewModel.isPlaying ? 1.0 : 0.92)
        .animation(.spring(duration: 0.4), value: viewModel.isPlaying)
    }

    // MARK: Track Info

    private var trackInfoView: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 6) {
                Text(viewModel.track.name)
                    .font(.title2)
                    .fontWeight(.bold)
                    .lineLimit(2)

                Text(viewModel.track.artist)
                    .font(.body)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            // Error badge
            if case .error = viewModel.playbackState {
                Image(systemName: "speaker.slash")
                    .foregroundStyle(.secondary)
                    .padding(.top, 4)
            }
        }
    }

    // MARK: Progress Bar

    private var progressView: some View {
        VStack(spacing: 8) {
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.secondary.opacity(0.2))
                        .frame(height: 4)

                    Capsule()
                        .fill(Color.pink)
                        .frame(width: geo.size.width * viewModel.progress, height: 4)
                }
            }
            .frame(height: 4)

            HStack {
                Text(viewModel.currentTime)
                Spacer()
                Text(viewModel.duration)
            }
            .font(.caption)
            .foregroundStyle(.secondary)
            .monospacedDigit()
        }
    }

    // MARK: Playback Controls

    private var controlsView: some View {
        HStack(spacing: 48) {
            // Previous (decorative)
            Button {
                // Optional: implement previous track via router
            } label: {
                Image(systemName: "backward.fill")
                    .font(.title2)
                    .foregroundStyle(.secondary)
            }

            // Play / Pause
            Button {
                viewModel.togglePlayback()
            } label: {
                ZStack {
                    Circle()
                        .fill(Color.pink)
                        .frame(width: 70, height: 70)
                        .shadow(color: .pink.opacity(0.4), radius: 12, x: 0, y: 6)

                    if case .loading = viewModel.playbackState {
                        ProgressView()
                            .tint(.white)
                            .scaleEffect(1.2)
                    } else {
                        Image(systemName: viewModel.isPlaying ? "pause.fill" : "play.fill")
                            .font(.title2)
                            .foregroundStyle(.white)
                            .offset(x: viewModel.isPlaying ? 0 : 2)
                    }
                }
            }
            .disabled({
                if case .loading = viewModel.playbackState { return true }
                if case .error = viewModel.playbackState { return true }
                return false
            }())

            // Next (decorative)
            Button {
                // Optional: implement next track via router
            } label: {
                Image(systemName: "forward.fill")
                    .font(.title2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 8)
    }
}
