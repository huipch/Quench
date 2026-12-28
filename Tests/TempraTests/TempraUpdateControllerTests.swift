import Foundation
import Testing
@testable import Tempra

@Suite("Tempra update controller")
@MainActor
struct TempraUpdateControllerTests {
    @Test("Automatic update checks are disabled unless Info.plist enables them")
    func automaticUpdateChecksFollowInfoDictionary() {
        #expect(!TempraUpdateController.isAutomaticCheckingEnabled(in: nil))
        #expect(!TempraUpdateController.isAutomaticCheckingEnabled(in: [:]))
        #expect(!TempraUpdateController.isAutomaticCheckingEnabled(in: [
            "SUEnableAutomaticChecks": false,
        ]))
        #expect(TempraUpdateController.isAutomaticCheckingEnabled(in: [
            "SUEnableAutomaticChecks": true,
        ]))
    }

    @Test("Disabled updater stays inert without starting Sparkle")
    func disabledUpdaterStaysInert() {
        let controller = TempraUpdateController(infoDictionary: [
            "SUEnableAutomaticChecks": false,
        ])

        #expect(!controller.canCheckForUpdates)
        controller.checkForUpdates()
        #expect(!controller.canCheckForUpdates)
    }
}
