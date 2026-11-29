import Foundation
import Testing
@testable import HalodeckCore

@Suite struct SystemActionsTests {
    @Test(arguments: [CornerAction.muteMicrophone, .playPause, .lockScreen, .missionControl, .appExpose, .showDesktop, .showApps])
    func cornerActionsSurviveSaveAndLoad(_ action: CornerAction) throws {
        var s = HalodeckSettings()
        s.corners[.bottomLeft] = action
        s.setCornerAction(action, for: .topLeft, clicks: 2)
        let back = try JSONDecoder().decode(HalodeckSettings.self, from: JSONEncoder().encode(s))
        #expect(back.corners[.bottomLeft] == action)
        #expect(back.cornerAction(.topLeft, clicks: 2) == action)
    }

    @Test func playPauseNeedsNoSetup() {
        var s = HalodeckSettings()
        s.corners[.bottomLeft] = .playPause
        #expect(s.activeCorners.contains(.bottomLeft))
    }

    @Test func playPauseLoadsFromItsStoredName() throws {
        let s = try JSONDecoder().decode(HalodeckSettings.self,
                                         from: Data(#"{"corners":{"bottomRight":{"playPause":{}}}}"#.utf8)).sanitized()
        #expect(s.corners[.bottomRight] == .playPause)
    }
}
