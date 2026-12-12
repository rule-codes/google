#if YouTube
    import Coder_Macros
    public import IETF_RFC_5646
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
            @Named("defaultLanguage")
            public var language: IETF.RFC.`5646`.Tag?
            @Named("defaultAudioLanguage")
            public var audio: IETF.RFC.`5646`.Tag?

            public init(
                title: String,
                description: String,
                categoryId: String? = nil,
                language: IETF.RFC.`5646`.Tag? = nil,
                audio: IETF.RFC.`5646`.Tag? = nil
            ) {
                self.title = title
                self.description = description
                self.categoryId = categoryId
                self.language = language
                self.audio = audio
            }
        }
    }
#endif
