import Foundation
import PracticeKit

enum MarketDeck {
    enum Issue: Error {
        case missingFile
        case incompleteCards
    }

    static func load(bundle: Bundle = .main) throws -> [Card] {
        guard let url = bundle.url(forResource: "Market", withExtension: "json") else { throw Issue.missingFile }
        return try decode(Data(contentsOf: url))
    }

    static func decode(_ data: Data) throws -> [Card] {
        let cards = try JSONDecoder().decode([Card].self, from: data)
        guard !cards.isEmpty, cards.allSatisfy({ card in
            [card.front, card.back, card.example].allSatisfy {
                !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            }
        }) else { throw Issue.incompleteCards }
        return cards
    }
}
