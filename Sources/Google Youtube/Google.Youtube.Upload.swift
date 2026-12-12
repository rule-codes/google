#if Youtube
    public import IETF_RFC_3986
    public import IETF_RFC_9110

    extension Google.Youtube {
        @frozen public struct Upload: Sendable, Hashable {
            public let address: IETF.RFC.`3986`.URI

            public init(address: IETF.RFC.`3986`.URI) {
                self.address = address
            }
        }
    }

    extension Google.Youtube.Upload {
        public static var step: Int { 262_144 }

        public static var length: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-Upload-Content-Length") }

        public static var type: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-Upload-Content-Type") }
    }
#endif
