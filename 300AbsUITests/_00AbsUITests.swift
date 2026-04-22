//
//  _00AbsUITests.swift
//  300AbsUITests
//
//  Created by Артем Алесенко on 21.04.2026.
//

import XCTest

final class _00AbsUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testHomeDashboardVisibleOnLaunch() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.staticTexts["300 Пресс"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.buttons["home.startWorkoutButton"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.otherElements["home.premiumBanner"].exists)
        XCTAssertTrue(app.otherElements["home.nextWorkoutCard"].exists)
    }

    @MainActor
    func testLaunchPerformance() throws {
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
