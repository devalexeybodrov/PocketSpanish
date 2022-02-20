/// A prompt and its translation. The same word can occur in different contexts.
public struct Card: Equatable, Codable {
    public let front: String
    public let back: String
    public let example: String

    public init(front: String, back: String, example: String) {
        self.front = front
        self.back = back
        self.example = example
    }
}
