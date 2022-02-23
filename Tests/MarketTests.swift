@testable import PocketSpanish
import XCTest

final class MarketTests: XCTestCase {
    func testAppLoadsTheBundledDeck() throws {
        let cards = try MarketDeck.load()
        XCTAssertEqual(cards.count, 6)
        XCTAssertEqual(cards.first?.front, "la naranja")
        XCTAssertEqual(cards.last?.back, "the change")
    }

    func testEmptyDeckIsReported() {
        XCTAssertThrowsError(try MarketDeck.decode(Data("[]".utf8)))
    }
}
