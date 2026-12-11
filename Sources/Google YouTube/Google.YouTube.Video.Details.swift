public import JSON
public import JSON_Macros

extension Google.YouTube.Video {
    @Coded(nulls: .omitted)
    public struct Details: JSON.Coded, Sendable, Hashable {
        public var snippet: Snippet
        public var status: Status

        public init(snippet: Snippet, status: Status) {
            self.snippet = snippet
            self.status = status
        }
    }
}

extension Google.YouTube.Video.Details {
    public init(title: String, description: String, category: String = "27", language: String? = nil) {
        self.init(
            snippet: .init(title: title, description: description, categoryId: category, defaultLanguage: language, defaultAudioLanguage: language),
            status: .init(privacyStatus: .private, selfDeclaredMadeForKids: false, embeddable: true)
        )
    }
}
