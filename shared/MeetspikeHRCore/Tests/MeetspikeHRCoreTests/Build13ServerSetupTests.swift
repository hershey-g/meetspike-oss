import XCTest
@testable import MeetspikeHRCore

final class Build13ServerSetupTests: XCTestCase {
    func testBuild13IsTheNewestReleaseNote() throws {
        let release = try XCTUnwrap(ReleaseNotes.all.first)
        XCTAssertEqual(release.build, 13)
        XCTAssertEqual(release.version, "1.2")
        for item in release.items {
            XCTAssertFalse(item.contains("\u{2014}"), "no em dash: \(item)")
            XCTAssertLessThan(item.count, 120, "short, plain, one line: \(item)")
        }
        XCTAssertEqual(WhatsNew.decide(stored: 12, existingInstall: true, current: 13).releases.map(\.build), [13])
    }

    func testThePromptPointsAtThePublicRepoAndTheRealCommands() {
        let prompt = ServerSetupGuide.prompt
        XCTAssertTrue(prompt.contains("https://github.com/hershey-g/meetspike-oss"))
        for command in ["npm install", "npx wrangler login", "npm run setup", "npm run deploy:production", "/setup",
                        "docs/IPHONE-ONBOARDING.md", "Scan setup code"] {
            XCTAssertTrue(prompt.contains(command), command)
        }
        XCTAssertFalse(prompt.contains("\\"), "no leftover line continuations")
        XCTAssertFalse(prompt.hasPrefix(" "), "no leftover indentation")
    }

    func testSetupCopyHasNoDashesAndSaysTheTime() {
        let all = [ServerSetupGuide.title, ServerSetupGuide.message, ServerSetupGuide.aiLine,
                   ServerSetupGuide.haveServerLine, ServerSetupGuide.prompt]
        for text in all {
            XCTAssertFalse(text.contains("\u{2014}"), "no em dash: \(text)")
            XCTAssertFalse(text.contains("\u{2013}"), "no en dash: \(text)")
        }
        XCTAssertTrue(ServerSetupGuide.aiLine.contains("15 to 20 minutes"))
        XCTAssertTrue(ServerSetupGuide.message.contains("Cloudflare account"))
    }

    func testNotConfiguredSaysItNeedsAServer() {
        XCTAssertTrue(APIError.notConfigured.message.contains("server"))
        XCTAssertTrue(APIError.notConfigured.message.contains("Menu"))
    }
}
