public import JSON
public import JSON_Macros

extension Google.YouTube.Comment.Thread {
    @Coded(nulls: .omitted)
    public struct Snippet: JSON.Coded, Sendable, Hashable {
        public var channelId: String?
        public var videoId: Google.YouTube.Video.ID?
        public var topLevelComment: Google.YouTube.Comment

        public init(channelId: String?, videoId: Google.YouTube.Video.ID?, topLevelComment: Google.YouTube.Comment) {
            self.channelId = channelId
            self.videoId = videoId
            self.topLevelComment = topLevelComment
        }
    }
}
