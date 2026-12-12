#if YouTube
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Google.YouTube.Comment.Thread {
        @Coded(nulls: .omitted)
        public struct Snippet: JSON.Coded, Sendable, Hashable {
            @Named("channelId")
            public var channel: String?
            @Named("videoId")
            public var video: Google.YouTube.Video.ID?
            @Named("topLevelComment")
            public var comment: Google.YouTube.Comment

            public init(channel: String?, video: Google.YouTube.Video.ID?, comment: Google.YouTube.Comment) {
                self.channel = channel
                self.video = video
                self.comment = comment
            }
        }
    }
#endif
