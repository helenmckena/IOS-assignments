import Foundation
import Observation

// MARK: - HeroViewModel
/// Fetches data from API, holds current hero state, exposes properties to the View.
/// All networking and state management lives here — never in the View.
@Observable
@MainActor
final class HeroViewModel {

    // MARK: - Published State
    var hero: Hero?
    var isLoading: Bool = false
    var errorMessage: String?

    // MARK: - Actions

    /// Fetches a new random Marvel hero from the API
    func fetchRandomHero() async {
        isLoading = true
        errorMessage = nil

        do {
            hero = try await HeroService.fetchRandomMarvelHero()
        } catch {
            errorMessage = "Could not load hero. Check your connection and try again."
        }

        isLoading = false
    }
}
