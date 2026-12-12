#if Youtube
    public import HTTP
    public import HTTP_Router_Interface
    public import Interface

    extension Google.Youtube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Comments: Comments.Interface, Sendable {
            public protocol Interface {
                func list(_ query: Google.Youtube.Comment.Query) async throws(Google.Youtube.Failure) -> Google.Youtube.Comment.Page
            }
        }
    }

    extension Google.Youtube.Comments: HTTP.Interface {}
#endif
