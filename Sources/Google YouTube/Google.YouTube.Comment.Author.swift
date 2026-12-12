#if YouTube
    public import JSON
    public import JSON_Macros

    extension Google.YouTube.Comment {
        @Coded
        public struct Author: JSON.Coded, Sendable, Hashable {
            public var value: String

            public init(value: String) {
                self.value = value
            }
        }
    }
#endif
