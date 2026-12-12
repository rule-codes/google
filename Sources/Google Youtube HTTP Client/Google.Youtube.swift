#if HTTPClient
    public import Google_Youtube
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110

    extension Google.Youtube {
        public static func client(over client: HTTP.Client) -> HTTP.Client {
            client.prepared { request throws(HTTP.Client.Error) in
                guard case .origin = request.target else { return request }
                guard let reference = request.target.reference else { throw .malformed }
                let origin = reference == "/token" || reference.hasPrefix("/token?") ? Self.oauth : Self.data
                var request = request
                do {
                    request.target = .resource(try origin.resolve(reference))
                } catch {
                    throw .malformed
                }
                return request
            }
        }

        static var oauth: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://oauth2.googleapis.com") }

        static var data: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com") }
    }
#endif
