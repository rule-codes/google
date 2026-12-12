#if Youtube
    public import IETF_RFC_3986
    public import JSON
    public import JSON_Macros

    extension Google.Youtube {
        @Coded(nulls: .omitted)
        public struct Video: JSON.Coded, Sendable, Hashable {
            public var id: ID
            public var snippet: Snippet?
            public var status: Status?

            public init(id: ID, snippet: Snippet? = nil, status: Status? = nil) {
                self.id = id
                self.snippet = snippet
                self.status = status
            }
        }
    }

    extension Google.Youtube.Video {
        public static func `public`(_ id: ID) -> Self {
            Self(id: id, status: Status(privacy: .public, selfDeclaredMadeForKids: false, embeddable: true))
        }

        public var address: IETF.RFC.`3986`.URI {
            IETF.RFC.`3986`.URI(unchecked: "https://youtu.be/" + id.description)
        }
    }

    extension Google.Youtube.Video {
        public static func id(in address: IETF.RFC.`3986`.URI) -> ID? {
            guard var host = address.host?.registeredNameValue?.lowercased() else { return nil }
            if host.hasPrefix("www.") { host.removeFirst(4) }
            let parts = (address.path?.segments ?? []).filter { !$0.isEmpty }
            let id: String?
            switch host {
            case "youtu.be":
                id = parts.first

            case "youtube.com", "m.youtube.com":
                id = parts.first == "shorts" || parts.first == "live" ? parts.dropFirst().first : address.query?.first(for: "v")

            default:
                id = nil
            }
            return id.map(ID.init(rawValue:))
        }
    }
#endif
