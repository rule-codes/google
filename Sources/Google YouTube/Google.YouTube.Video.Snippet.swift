import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube.Video {
    @Coded(nulls: .omitted)
    public struct Snippet: JSON.Coded, Sendable, Hashable {
        @Absent("")
        public var title: String
        @Absent("")
        public var description: String
        public var categoryId: String?
        public var defaultLanguage: String?
        public var defaultAudioLanguage: String?

        public init(
            title: String,
            description: String,
            categoryId: String? = nil,
            defaultLanguage: String? = nil,
            defaultAudioLanguage: String? = nil
        ) {
            self.title = title
            self.description = description
            self.categoryId = categoryId
            self.defaultLanguage = defaultLanguage
            self.defaultAudioLanguage = defaultAudioLanguage
        }
    }
}
