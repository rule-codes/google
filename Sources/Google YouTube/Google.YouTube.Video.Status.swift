#if YouTube
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Google.YouTube.Video {
        @Coded(nulls: .omitted)
        public struct Status: JSON.Coded, Sendable, Hashable {
            @Named("uploadStatus")
            public var upload: Upload?
            @Named("privacyStatus")
            public var privacy: Privacy?
            @Named("rejectionReason")
            public var rejection: String?
            @Named("failureReason")
            public var failure: String?
            public var selfDeclaredMadeForKids: Bool?
            public var embeddable: Bool?

            public init(
                upload: Upload? = nil,
                privacy: Privacy? = nil,
                rejection: String? = nil,
                failure: String? = nil,
                selfDeclaredMadeForKids: Bool? = nil,
                embeddable: Bool? = nil
            ) {
                self.upload = upload
                self.privacy = privacy
                self.rejection = rejection
                self.failure = failure
                self.selfDeclaredMadeForKids = selfDeclaredMadeForKids
                self.embeddable = embeddable
            }
        }
    }
#endif
