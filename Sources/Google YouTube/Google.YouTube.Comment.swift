#if YouTube
    public import JSON
    public import JSON_Macros

    extension Google.YouTube {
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

    extension Google.YouTube.Comment {
        public typealias Page = Google.YouTube.List<Google.YouTube.Comment.Thread>
    }
#endif
