#if YouTube
    extension Google.YouTube {
        @frozen public struct Credential: Sendable, Hashable {
            public let id: String
            public let secret: String

            public init(id: String, secret: String) {
                self.id = id
                self.secret = secret
            }
        }
    }
#endif
