import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Macros

extension Google.YouTube.Comment {
    @Coded(nulls: .omitted)
    public struct Snippet: JSON.Coded, Sendable, Hashable {
        @Absent("")
        public var textOriginal: String
        @Absent("")
        public var authorDisplayName: String
        public var authorChannelId: Author?
        public var likeCount: Int?
        public var publishedAt: String?
        public var parentId: String?

        public init(
            textOriginal: String,
            authorDisplayName: String,
            authorChannelId: Author? = nil,
            likeCount: Int? = nil,
            publishedAt: String? = nil,
            parentId: String? = nil
        ) {
            self.textOriginal = textOriginal
            self.authorDisplayName = authorDisplayName
            self.authorChannelId = authorChannelId
            self.likeCount = likeCount
            self.publishedAt = publishedAt
            self.parentId = parentId
        }
    }
}

extension Google.YouTube.Comment.Snippet {
    public var published: IETF.RFC.`3339`.DateTime? {
        guard let publishedAt else { return nil }
        do throws(IETF.RFC.`3339`.DateTime.Error) {
            return try IETF.RFC.`3339`.DateTime(publishedAt)
        } catch {
            return nil
        }
    }
}
