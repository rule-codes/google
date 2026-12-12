#if Youtube
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Google.Youtube {
        @Coded(nulls: .omitted)
        public struct List<Item: JSON.Coded & Hashable & Sendable>: JSON.Coded, Hashable, Sendable {
            @Absent([])
            public var items: [Item]
            @Named("nextPageToken")
            public var token: String?

            public init(items: [Item], token: String? = nil) {
                self.items = items
                self.token = token
            }
        }
    }
#endif
