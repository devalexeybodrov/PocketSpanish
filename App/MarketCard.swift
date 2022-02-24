import PracticeKit
import SwiftUI

struct MarketCard: View {
    let card: Card
    let revealed: Bool

    private let ink = Color(red: 0.08, green: 0.2, blue: 0.21)
    private let tomato = Color(red: 0.89, green: 0.32, blue: 0.21)

    var body: some View {
        VStack(spacing: 0) {
            awning
            VStack(spacing: 18) {
                Text("AT THE MARKET")
                    .font(.caption.bold())
                    .tracking(1)
                Text(card.front)
                    .font(.system(size: 39, weight: .bold, design: .serif))
                    .minimumScaleFactor(0.6)
                    .lineLimit(1)
                Divider()
                if revealed {
                    Text(card.back)
                        .font(.title2.bold())
                    Text(card.example)
                        .font(.body.italic())
                } else {
                    Text("What does this mean?")
                        .font(.body)
                        .foregroundColor(ink.opacity(0.75))
                }
            }
            .multilineTextAlignment(.center)
            .foregroundColor(ink)
            .padding(22)
            .frame(maxWidth: .infinity, minHeight: 268)
        }
        .background(Color(red: 1, green: 0.94, blue: 0.8))
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }

    private var awning: some View {
        HStack(spacing: 0) {
            ForEach(0 ..< 11, id: \.self) { stripe in
                Capsule()
                    .fill(stripe.isMultiple(of: 2) ? tomato : Color.white)
                    .frame(height: 78)
                    .offset(y: -16)
            }
        }
        .frame(height: 48)
        .accessibilityHidden(true)
    }
}
