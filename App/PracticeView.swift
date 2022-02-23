import PracticeKit
import SwiftUI

struct PracticeView: View {
    private let cards: [Card]
    @State private var round: Round

    init(cards: [Card]) {
        self.cards = cards
        _round = State(initialValue: Round(cards: cards))
    }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    if let card = round.current {
                        Text(card.front).font(.largeTitle)
                        if round.isRevealed {
                            Text(card.back)
                            Text(card.example)
                            HStack {
                                Button("Again") { round.rate(.again) }
                                Button("Got it") { round.rate(.remembered) }
                            }
                        } else {
                            Button("Show answer") { round.reveal() }
                        }
                    } else {
                        Text("All done!")
                        Button("Start over") { round = Round(cards: cards) }
                    }
                }
                .padding(20)
            }
            .navigationTitle("Pocket Spanish")
        }
        .navigationViewStyle(.stack)
    }
}
