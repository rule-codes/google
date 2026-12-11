public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(nulls: .omitted)
    public struct Channel: JSON.Coded, Sendable, Hashable {
        public var id: String
        public var snippet: Snippet?

        public init(id: String, snippet: Snippet?) {
            self.id = id
            self.snippet = snippet
        }
    }
}

extension Google.YouTube.Channel {
    @Coded
    public struct Snippet: JSON.Coded, Sendable, Hashable {
        public var title: String

        public init(title: String) {
            self.title = title
        }
    }
}
