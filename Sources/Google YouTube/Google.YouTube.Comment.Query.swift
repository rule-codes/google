#if YouTube
    public import Cardinal
    public import Form
    public import Form_Macros

    extension Google.YouTube.Comment {
        @Form
        @frozen public struct Query: Form.Coded, Sendable, Hashable {
            public var videoId: Google.YouTube.Video.ID
            public var maxResults: Cardinal?
            public var pageToken: String?
            public var key: String

            public init(videoId: Google.YouTube.Video.ID, maxResults: Cardinal? = nil, pageToken: String? = nil, key: String) {
                self.videoId = videoId
                self.maxResults = maxResults
                self.pageToken = pageToken
                self.key = key
            }
        }
    }
#endif
