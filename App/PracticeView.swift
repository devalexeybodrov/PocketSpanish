import PracticeKit
import SwiftUI

struct PracticeView: View {
    private let cards: [Card]
    private let teal = Color(red: 0.05, green: 0.35, blue: 0.32)
    @State private var round: Round

    init(cards: [Card]) {
        self.cards = cards
        _round = State(initialValue: Round(cards: cards))
    }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    progress
                    if let card = round.current {
                        MarketCard(card: card, revealed: round.isRevealed)
                        controls
                    } else {
                        Text("All done!").font(.title.bold())
                        Text(round.reviews == 1 ? "1 extra try" : "\(round.reviews) extra tries")
                        Button { round = Round(cards: cards) } label: {
                            actionLabel("Start over")
                        }
                    }
                }
                .padding(20)
            }
            .navigationTitle("Pocket Spanish")
            .toolbar {
                if round.canUndo {
                    Button("Undo") { round.undo() }
                }
            }
        }
        .navigationViewStyle(.stack)
    }

    private var progress: some View {
        VStack(spacing: 10) {
            HStack {
                Text("Remembered").font(.headline)
                Spacer()
                Text("\(round.completed) of \(round.total)").monospacedDigit()
            }
            ProgressView(value: Double(round.completed), total: Double(max(round.total, 1)))
                .tint(teal)
        }
    }

    @ViewBuilder private var controls: some View {
        if round.isRevealed {
            HStack(spacing: 16) {
                Button { round.rate(.again) } label: {
                    Text("Again")
                        .font(.headline)
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .foregroundColor(.primary)
                        .background(Color(UIColor.secondarySystemBackground))
                        .cornerRadius(14)
                }
                Button { round.rate(.remembered) } label: {
                    actionLabel("Got it")
                }
            }
        } else {
            Button { round.reveal() } label: {
                actionLabel("Show answer")
            }
        }
    }

    private func actionLabel(_ title: String) -> some View {
        Text(title)
            .font(.headline)
            .frame(maxWidth: .infinity, minHeight: 52)
            .foregroundColor(.white)
            .background(teal)
            .cornerRadius(14)
    }
}
