import XCTest

@MainActor
final class GalleryUITests: XCTestCase {
    func testControlsUpdatePreviewAndReset() {
        let app = XCUIApplication()
        app.launch()
        app.buttons["Roof garden"].tap()
        // Floating iPad tabs expose both the tab and its label as buttons.
        app.buttons.matching(identifier: "Controls").firstMatch.tap()
        app.buttons["90 min"].tap()
        app.buttons["Increment"].tap()

        app.buttons.matching(identifier: "Layouts").firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Roof garden · 90 min"].exists)
        XCTAssertTrue(app.staticTexts["8 of 17 seats booked"].exists)

        app.buttons["Materials"].tap()
        let materials = NSPredicate(format: "label BEGINSWITH 'Bring a sketchbook'")
        XCTAssertTrue(app.staticTexts.containing(materials).firstMatch.exists)
        app.buttons["Reminders"].tap()
        XCTAssertFalse(app.switches["Email"].exists)

        app.buttons["Reset"].tap()
        XCTAssertTrue(app.staticTexts["Glasshouse · 60 min"].exists)
        XCTAssertTrue(app.staticTexts["8 of 16 seats booked"].exists)
        app.buttons["Edit"].tap()
        XCTAssertTrue(app.buttons["Glasshouse"].isSelected)
    }
}
