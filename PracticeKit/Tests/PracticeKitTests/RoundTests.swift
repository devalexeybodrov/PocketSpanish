import PracticeKit
import XCTest

final class RoundTests: XCTestCase {
    private let first = Card(front: "uno", back: "one", example: "Uno más.")
    private let second = Card(front: "dos", back: "two", example: "Dos más.")

    func testMissedCardComesBackAfterTheOthers() {
        var round = Round(cards: [first, second])
        round.reveal()
        round.rate(.again)
        XCTAssertEqual(round.current, second)
        XCTAssertFalse(round.isRevealed)
        XCTAssertEqual(round.completed, 0)
        round.reveal()
        round.rate(.remembered)
        XCTAssertEqual(round.current, first)
        XCTAssertEqual(round.completed, 1)
        XCTAssertEqual(round.reviews, 1)
    }

    func testDoubleTapDoesNotRateTheNextCard() {
        var round = Round(cards: [first, second])
        round.reveal()
        round.rate(.remembered)
        round.rate(.remembered)
        XCTAssertEqual(round.current, second)
        XCTAssertEqual(round.completed, 1)
    }

    func testLastCardStillNeedsToBeRemembered() {
        var round = Round(cards: [first])
        round.reveal()
        round.rate(.again)
        XCTAssertEqual(round.current, first)
        XCTAssertFalse(round.isRevealed)
        round.reveal()
        round.rate(.remembered)
        XCTAssertNil(round.current)
        XCTAssertEqual(round.completed, round.total)
    }

    func testEmptyRoundIgnoresBothActions() {
        var round = Round(cards: [])
        round.reveal()
        round.rate(.again)
        XCTAssertFalse(round.isRevealed)
        XCTAssertEqual(round.reviews, 0)
    }
}
