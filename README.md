# Pocket Spanish

I used to put words I missed at the back of a pile of index cards. I wanted to try the same thing with a tiny Spanish deck.

<img src="Docs/PocketSpanish.png" width="285" alt="A card for la naranja under a striped market awning">

Tap **Show answer** on *la naranja*. Choose **Again** and the orange goes to the back of the pile. **Got it** takes it out of this round. If you tap the wrong one, **Undo** brings the card back, even after the last word.

The part I wanted to get right was undoing **Again**. The card is already in the pile. Just putting it back on top would leave me with two oranges.

[PracticeKit](PracticeKit/Package.swift) owns the [round](PracticeKit/Sources/PracticeKit/Round.swift). It knows nothing about SwiftUI or Spanish. The app reads [six words](App/Market.json) and keeps the current round in memory. Closing the app starts a fresh round next time.

## Run it

Open [PocketSpanish.xcodeproj](PocketSpanish.xcodeproj) and select an iPhone simulator. Press ⌘R to run or ⌘U to run the tests. The local PracticeKit package is included. From this folder, run `swift test --package-path PracticeKit` to check the six round tests separately.

The February 2022 target is Xcode 13.2, Swift 5.5.2, iOS 15.2 SDK and iOS 15 or later. I ran the tests and took the screenshot with Xcode 26.3 on an iPhone 15 Pro simulator running iOS 18.6.

Reconstructed exercise. Author dates and times follow a reconstructed study schedule. Committer dates record the rebuild.
