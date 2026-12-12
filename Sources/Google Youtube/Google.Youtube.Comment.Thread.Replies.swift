#if Youtube
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Google.Youtube.Comment.Thread {
        @Coded
        public struct Replies: JSON.Coded, Sendable, Hashable {
            @Absent([])
            public var comments: [Google.Youtube.Comment]

            public init(comments: [Google.Youtube.Comment]) {
                self.comments = comments
            }
        }
    }
#endif
