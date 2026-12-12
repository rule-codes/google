#if YouTube
    public import HTTP
    public import HTTP_Router_Interface
    public import Interface

    extension Google.YouTube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Comments: Comments.Interface, Sendable {
            public protocol Interface {
                func list(_ query: Google.YouTube.Comment.Query) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment.Page
            }
        }
    }

    extension Google.YouTube.Comments: HTTP.Interface {}
#endif
