#if Youtube
    public import Cardinal
    public import Form
    public import Form_Macros

    extension Google.Youtube.Comment {
        @Form
        @frozen public struct Query: Form.Coded, Sendable, Hashable {
            public var videoId: Google.Youtube.Video.ID
            public var maxResults: Cardinal?
            public var pageToken: String?
            public var key: String

            public init(videoId: Google.Youtube.Video.ID, maxResults: Cardinal? = nil, pageToken: String? = nil, key: String) {
                self.videoId = videoId
                self.maxResults = maxResults
                self.pageToken = pageToken
                self.key = key
            }
        }
    }
#endif
