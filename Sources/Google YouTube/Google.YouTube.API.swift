#if YouTube
    public import HTTP
    public import HTTP_Router
    public import HTTP_Router_Interface
    public import IETF_RFC_3986
    public import Interface

    extension Google.YouTube {
        @Interface
        @frozen public struct API: API.Interface, Sendable {
            public protocol Interface {
                var tokens: Google.YouTube.Tokens { get }
                var channels: Google.YouTube.Channels { get }
                var videos: Google.YouTube.Videos { get }
                var uploads: Google.YouTube.Uploads { get }
                var comments: Google.YouTube.Comments { get }
            }
        }
    }

    extension Google.YouTube.API: HTTP.Interface {}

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
