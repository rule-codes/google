#if Youtube
    public import HTTP
    public import HTTP_Router_Interface
    public import Interface

    extension Google.Youtube {
        @Interface
        @frozen public struct API: API.Interface, Sendable {
            public protocol Interface {
                var tokens: Google.Youtube.Tokens { get }
                var channels: Google.Youtube.Channels { get }
                var videos: Google.Youtube.Videos { get }
                var uploads: Google.Youtube.Uploads { get }
                var comments: Google.Youtube.Comments { get }
            }
        }
    }

    extension Google.Youtube.API: HTTP.Interface {}
#endif
