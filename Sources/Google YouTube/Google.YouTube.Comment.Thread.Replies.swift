#if YouTube
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Google.YouTube.Comment.Thread {
        @Coded
        public struct Replies: JSON.Coded, Sendable, Hashable {
            @Absent([])
            public var comments: [Google.YouTube.Comment]

            public init(comments: [Google.YouTube.Comment]) {
                self.comments = comments
            }
        }
    }
#endif
