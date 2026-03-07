import SwiftUI

// MARK: - Tracks View (Screen 2)

struct TracksView: View {

    // MARK: Properties

    @State var viewModel: TracksViewModel
    let onTrackTapped: (Track) -> Void

    // MARK: Body

    var body: some View {
        Group {
            if viewModel.isLoading {
                loadingView
            } else if let error = viewModel.errorMessage {
                errorView(message: error)
            } else {
                trackList
            }
        }
        .navigationTitle(viewModel.album.name)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadTracks()
        }
    }

    // MARK: Track List

    private var trackList: some View {
        List {
            // Album header section
            Section {
                albumHeader
            }
            .listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)
            .listRowSeparator(.hidden)

            // Tracks section
            Section {
                ForEach(viewModel.tracks) { track in
                    TrackRowView(track: track)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            onTrackTapped(track)
                        }
                        .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                }
            }
        }
        .listStyle(.plain)
    }

    // MARK: Album Header

    private var albumHeader: some View {
        VStack(spacing: 16) {
            AsyncImage(url: URL(string: viewModel.album.hdArtworkUrl)) { phase in
                switch phase {
                case .empty:
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.secondary.opacity(0.2))
                        .overlay(ProgressView())
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                case .failure:
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.secondary.opacity(0.2))
                        .overlay(
                            Image(systemName: "music.note")
                                .font(.system(size: 40))
                                .foregroundStyle(.secondary)
                        )
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 200, height: 200)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.25), radius: 20, x: 0, y: 8)

            VStack(spacing: 6) {
                Text(viewModel.album.name)
                    .font(.title2)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)

                Text(viewModel.album.artist)
                    .font(.subheadline)
                    .foregroundStyle(.pink)
                    .fontWeight(.medium)

                HStack(spacing: 6) {
                    Text(viewModel.album.year)
                    Text("·")
                    Text("\(viewModel.album.trackCount) songs")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .padding(.horizontal, 16)
    }

    // MARK: States

    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.5)
            Text("Loading tracks...")
                .foregroundStyle(.secondary)
                .font(.subheadline)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func errorView(message: String) -> some View {
        VStack(spacing: 20) {
            Image(systemName: "exclamationmark.circle")
                .font(.system(size: 50))
                .foregroundStyle(.red)
            Text("Could not load tracks")
                .font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            Button("Retry") {
                Task { await viewModel.loadTracks() }
            }
            .buttonStyle(.borderedProminent)
            .tint(.pink)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Track Row View

struct TrackRowView: View {

    let track: Track

    var body: some View {
        HStack(spacing: 14) {
            // Track number
            Text("\(track.trackNumber)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(width: 28, alignment: .center)

            // Track info
            VStack(alignment: .leading, spacing: 3) {
                Text(track.name)
                    .font(.body)
                    .lineLimit(1)
                Text(track.artist)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer()

            // Duration + preview indicator
            HStack(spacing: 6) {
                if track.previewUrl != nil {
                    Image(systemName: "play.circle")
                        .font(.caption)
                        .foregroundStyle(.pink)
                }
                Text(track.formattedDuration)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
        }
        .padding(.vertical, 10)
    }
}
