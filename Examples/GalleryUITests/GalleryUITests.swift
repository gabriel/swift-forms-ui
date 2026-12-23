import XCTest

@MainActor
final class GalleryUITests: XCTestCase {
    func testControlsUpdatePreviewAndReset() {
        let app = XCUIApplication()
        app.launch()
        app.buttons["Roof garden"].tap()
        app.tabBars.buttons["Controls"].tap()
        app.buttons["90 min"].tap()
        app.buttons["Increment"].tap()

        app.tabBars.buttons["Layouts"].tap()
        XCTAssertTrue(app.staticTexts["Roof garden · 90 min"].exists)
        XCTAssertTrue(app.staticTexts["8 of 17 seats booked"].exists)

        app.buttons["Materials"].tap()
        XCTAssertTrue(app.staticTexts.containing(NSPredicate(format: "label BEGINSWITH 'Bring a sketchbook'")).firstMatch.exists)
        app.buttons["Reminders"].tap()
        XCTAssertFalse(app.switches["Email"].exists)

        app.buttons["Reset"].tap()
        XCTAssertTrue(app.staticTexts["Glasshouse · 60 min"].exists)
        XCTAssertTrue(app.staticTexts["8 of 16 seats booked"].exists)
        app.buttons["Edit"].tap()
        XCTAssertTrue(app.buttons["Glasshouse"].isSelected)
    }
}
