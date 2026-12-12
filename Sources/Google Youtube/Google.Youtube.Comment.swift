#if Youtube
    public import JSON
    public import JSON_Macros

    extension Google.Youtube {
        @Coded(nulls: .omitted)
        public struct Comment: JSON.Coded, Sendable, Hashable {
            public var id: String
            public var snippet: Snippet

            public init(id: String, snippet: Snippet) {
                self.id = id
                self.snippet = snippet
            }
        }
    }

    extension Google.Youtube.Comment {
        public typealias Page = Google.Youtube.List<Google.Youtube.Comment.Thread>
    }
#endif
