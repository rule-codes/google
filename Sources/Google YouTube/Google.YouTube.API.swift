#if YouTube
    public import HTTP
    public import HTTP_Router_Interface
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
#endif
