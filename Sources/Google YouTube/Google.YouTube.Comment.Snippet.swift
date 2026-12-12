#if YouTube
    import Coder_Macros
    public import Cardinal
    public import IETF_RFC_3339
    public import JSON
    public import JSON_Macros

    extension Google.YouTube.Comment {
        @Coded(nulls: .omitted)
        public struct Snippet: JSON.Coded, Sendable, Hashable {
            @Named("textOriginal")
            @Absent("")
            public var text: String
            @Named("authorDisplayName")
            @Absent("")
            public var author: String
            @Named("authorChannelId")
            public var channel: Author?
            @Named("likeCount")
            public var likes: Cardinal?
            @Named("publishedAt")
            public var published: IETF.RFC.`3339`.DateTime?
            @Named("parentId")
            public var parent: String?

            public init(
                text: String,
                author: String,
                channel: Author? = nil,
                likes: Cardinal? = nil,
                published: IETF.RFC.`3339`.DateTime? = nil,
                parent: String? = nil
            ) {
                self.text = text
                self.author = author
                self.channel = channel
                self.likes = likes
                self.published = published
                self.parent = parent
            }
        }
    }

#endif
