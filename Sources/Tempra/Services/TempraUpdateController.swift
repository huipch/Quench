import Combine
import Foundation
import Sparkle

@MainActor
final class TempraUpdateController: ObservableObject {
    @Published private(set) var canCheckForUpdates = false

    private let updaterController: SPUStandardUpdaterController?

    static func isAutomaticCheckingEnabled(
        in infoDictionary: [String: Any]? = Bundle.main.infoDictionary
    ) -> Bool {
        infoDictionary?["SUEnableAutomaticChecks"] as? Bool ?? false
    }

    init(infoDictionary: [String: Any]? = Bundle.main.infoDictionary) {
        guard Self.isAutomaticCheckingEnabled(in: infoDictionary) else {
            updaterController = nil
            return
        }
        let updaterController = SPUStandardUpdaterController(
            startingUpdater: true,
            updaterDelegate: nil,
            userDriverDelegate: nil
        )
        self.updaterController = updaterController
        updaterController.updater.publisher(for: \.canCheckForUpdates)
            .assign(to: &$canCheckForUpdates)
    }

    func checkForUpdates() {
        updaterController?.checkForUpdates(nil)
    }
}
