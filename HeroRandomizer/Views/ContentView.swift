import SwiftUI

// MARK: - ContentView
/// Main View: displays hero data and Randomize button.
/// Contains NO networking code — all logic lives in HeroViewModel.
struct ContentView: View {
    @State private var viewModel = HeroViewModel()

    var body: some View {
        NavigationStack {
            ZStack {

                // MARK: Content
                Group {
                    if viewModel.isLoading {
                        // MARK: Loading State
                        VStack(spacing: 16) {
                            ProgressView()
                                .scaleEffect(1.4)
                            Text("Finding your hero…")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                    } else if let errorMessage = viewModel.errorMessage {
                        // MARK: Error State
                        VStack(spacing: 20) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .font(.system(size: 48))
                                .foregroundStyle(.orange)
                            Text(errorMessage)
                                .font(.body)
                                .multilineTextAlignment(.center)
                                .foregroundStyle(.secondary)
                                .padding(.horizontal)
                            Button("Try Again") {
                                Task { await viewModel.fetchRandomHero() }
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                    } else if let hero = viewModel.hero {
                        // MARK: Hero Card
                        HeroCardView(hero: hero)
                            .transition(.opacity.combined(with: .scale(scale: 0.97)))

                    } else {
                        // MARK: Empty / Welcome State
                        VStack(spacing: 20) {
                            Image(systemName: "bolt.fill")
                                .font(.system(size: 64))
                                .foregroundStyle(.yellow)
                            Text("Tap the button to\nmeet a Marvel hero!")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .multilineTextAlignment(.center)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                .animation(.easeInOut(duration: 0.3), value: viewModel.hero?.id)

                // MARK: Randomize Button (always visible at bottom)
                VStack {
                    Spacer()
                    Button {
                        Task { await viewModel.fetchRandomHero() }
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: "shuffle")
                                .font(.title3.bold())
                            Text("Randomize Hero")
                                .font(.title3.bold())
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            LinearGradient(
                                colors: [Color(red: 0.8, green: 0.1, blue: 0.1), Color(red: 0.95, green: 0.6, blue: 0.1)],
                                startPoint: .leading,
                                endPoint: .trailing
                            ),
                            in: RoundedRectangle(cornerRadius: 16)
                        )
                        .shadow(color: Color(red: 0.8, green: 0.1, blue: 0.1).opacity(0.4), radius: 10, y: 4)
                    }
                    .disabled(viewModel.isLoading)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 32)
                }
            }
            .navigationTitle("Marvel Randomizer")
            .navigationBarTitleDisplayMode(.inline)
        }
        .task {
            // Load first hero automatically on launch
            await viewModel.fetchRandomHero()
        }
    }
}

#Preview {
    ContentView()
}
