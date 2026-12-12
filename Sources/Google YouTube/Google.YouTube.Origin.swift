#if YouTube
    public import HTTP
    public import HTTP_Router
    public import IETF_RFC_3986

    extension Google.YouTube {
        public static func origin(serving reference: String) -> IETF.RFC.`3986`.URI {
            reference == "/token" || reference.hasPrefix("/token?") ? oauth : data
        }

        static var oauth: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://oauth2.googleapis.com") }

        static var data: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com") }
    }

    extension Google.YouTube.API {
        public static func address(of call: Call) throws(HTTP.Router.Error) -> IETF.RFC.`3986`.URI {
            guard let reference = try router.request(for: call).target.reference else { throw .unprintable }
            do {
                return try Google.YouTube.origin(serving: reference).resolve(reference)
            } catch {
                throw .unprintable
            }
        }
    }
#endif
