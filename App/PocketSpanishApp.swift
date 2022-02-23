import PracticeKit
import SwiftUI

@main
struct PocketSpanishApp: App {
    private let cards = try? MarketDeck.load()

    var body: some Scene {
        WindowGroup {
            if let cards = cards {
                PracticeView(cards: cards)
            } else {
                Text("Couldn’t open the market deck.")
            }
        }
    }
}
