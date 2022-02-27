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

    func testCardWithAMissingAnswerIsRejected() {
        let json = #"[{"front":"la bolsa","back":" ","example":"Una bolsa."}]"#
        XCTAssertThrowsError(try MarketDeck.decode(Data(json.utf8))) { error in
            XCTAssertEqual(error as? MarketDeck.Issue, .incompleteCards)
        }
    }
}
