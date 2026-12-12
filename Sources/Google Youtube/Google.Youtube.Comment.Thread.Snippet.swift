#if Youtube
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Google.Youtube.Comment.Thread {
        @Coded(nulls: .omitted)
        public struct Snippet: JSON.Coded, Sendable, Hashable {
            @Named("channelId")
            public var channel: String?
            @Named("videoId")
            public var video: Google.Youtube.Video.ID?
            @Named("topLevelComment")
            public var comment: Google.Youtube.Comment

            public init(channel: String?, video: Google.Youtube.Video.ID?, comment: Google.Youtube.Comment) {
                self.channel = channel
                self.video = video
                self.comment = comment
            }
        }
    }
#endif
