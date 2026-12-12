#if YouTube
    public import JSON
    public import JSON_Macros

    extension Google.YouTube.Comment {
        @Coded(nulls: .omitted)
        public struct Thread: JSON.Coded, Sendable, Hashable {
            public var snippet: Snippet
            public var replies: Replies?

            public init(snippet: Snippet, replies: Replies? = nil) {
                self.snippet = snippet
                self.replies = replies
            }
        }
    }

    extension Google.YouTube.Comment.Thread {
        public var comments: [Google.YouTube.Comment] {
            ([snippet.comment] + (replies?.comments ?? [])).filter { !$0.snippet.text.isEmpty }
        }

        public func channel(of comment: Google.YouTube.Comment) -> Google.YouTube.Comment.Channel {
            guard let owner = snippet.channel, comment.snippet.channel?.value == owner else { return .other }
            return .owner
        }
    }
#endif
