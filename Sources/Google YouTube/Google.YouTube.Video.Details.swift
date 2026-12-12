#if YouTube
    public import IETF_RFC_5646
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
        public init(title: String, description: String, category: String = "27", language: IETF.RFC.`5646`.Tag? = nil) {
            self.init(
                snippet: .init(title: title, description: description, categoryId: category, language: language, audio: language),
                status: .init(privacy: .private, selfDeclaredMadeForKids: false, embeddable: true)
            )
        }
    }
#endif
