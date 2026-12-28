import Foundation
import Testing
@testable import Quench

@Suite("Quench update controller")
@MainActor
struct QuenchUpdateControllerTests {
    @Test("Automatic update checks are disabled unless Info.plist enables them")
    func automaticUpdateChecksFollowInfoDictionary() {
        #expect(!QuenchUpdateController.isAutomaticCheckingEnabled(in: nil))
        #expect(!QuenchUpdateController.isAutomaticCheckingEnabled(in: [:]))
        #expect(!QuenchUpdateController.isAutomaticCheckingEnabled(in: [
            "SUEnableAutomaticChecks": false,
        ]))
        #expect(QuenchUpdateController.isAutomaticCheckingEnabled(in: [
            "SUEnableAutomaticChecks": true,
        ]))
    }

    @Test("Disabled updater stays inert without starting Sparkle")
    func disabledUpdaterStaysInert() {
        let controller = QuenchUpdateController(infoDictionary: [
            "SUEnableAutomaticChecks": false,
        ])

        #expect(!controller.canCheckForUpdates)
        controller.checkForUpdates()
        #expect(!controller.canCheckForUpdates)
    }
}
