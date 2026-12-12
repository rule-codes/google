#if Youtube
    public import JSON
    public import JSON_Macros

    extension Google.Youtube {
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
#endif
