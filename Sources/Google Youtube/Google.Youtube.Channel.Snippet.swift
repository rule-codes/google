#if Youtube
    public import JSON
    public import JSON_Macros

    extension Google.Youtube.Channel {
        @Coded
        public struct Snippet: JSON.Coded, Sendable, Hashable {
            public var title: String

            public init(title: String) {
                self.title = title
            }
        }
    }
#endif
