import UIKit
import SwiftUI

// MARK: - Router Protocol

protocol RouterProtocol: AnyObject {
    func start()
    func showTracks(for album: Album)
    func showPlayer(for track: Track)
}

// MARK: - AppRouter

final class AppRouter: RouterProtocol {

    // MARK: Properties

    let navigationController: UINavigationController

    // MARK: Init

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        setupNavigationBarAppearance()
    }

    // MARK: RouterProtocol

    /// Creates AlbumsView + ViewModel and sets it as the root of the navigation stack
    func start() {
        let viewModel = AlbumsViewModel()
        let view = AlbumsView(viewModel: viewModel) { [weak self] album in
            self?.showTracks(for: album)
        }
        let hostingController = UIHostingController(rootView: view)
        hostingController.navigationItem.title = "Music"
        navigationController.setViewControllers([hostingController], animated: false)
    }

    /// Creates TracksView + ViewModel and pushes a new UIHostingController
    func showTracks(for album: Album) {
        let viewModel = TracksViewModel(album: album)
        let view = TracksView(viewModel: viewModel) { [weak self] track in
            self?.showPlayer(for: track)
        }
        let hostingController = UIHostingController(rootView: view)
        navigationController.pushViewController(hostingController, animated: true)
    }

    /// Creates PlayerView + ViewModel and pushes a new UIHostingController
    func showPlayer(for track: Track) {
        let viewModel = PlayerViewModel(track: track)
        let view = PlayerView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: view)
        navigationController.pushViewController(hostingController, animated: true)
    }

    // MARK: Private

    private func setupNavigationBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.systemBackground
        appearance.titleTextAttributes = [.foregroundColor: UIColor.label]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.label]

        navigationController.navigationBar.standardAppearance = appearance
        navigationController.navigationBar.scrollEdgeAppearance = appearance
        navigationController.navigationBar.prefersLargeTitles = true
        navigationController.navigationBar.tintColor = .systemPink
    }
}
