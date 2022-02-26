/// A round ends when every card has been remembered once.
public struct Round {
    public enum Rating { case again, remembered }

    public let total: Int
    private var queue: [Card]
    private var lastRating: (card: Card, rating: Rating)?
    public var canUndo: Bool {
        lastRating != nil
    }

    public private(set) var isRevealed = false
    public private(set) var reviews = 0

    public var current: Card? {
        queue.first
    }

    public var completed: Int {
        total - queue.count
    }

    public init(cards: [Card]) {
        queue = cards
        total = cards.count
    }

    /// Reveal the current answer before giving it a rating.
    public mutating func reveal() {
        guard current != nil else { return }
        isRevealed = true
    }

    /// Move a missed card to the back, or retire a remembered one for this round.
    public mutating func rate(_ rating: Rating) {
        guard isRevealed, let card = current else { return }
        lastRating = (card, rating)
        queue.removeFirst()
        if rating == .again {
            queue.append(card)
            reviews += 1
        }
        isRevealed = false
    }

    /// Restore the most recently graded card with the answer still visible.
    public mutating func undo() {
        guard let previous = lastRating else { return }
        if previous.rating == .again {
            queue.removeLast()
            reviews -= 1
        }
        queue.insert(previous.card, at: 0)
        isRevealed = true
        lastRating = nil
    }
}
