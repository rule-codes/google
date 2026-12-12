#if YouTube
    public import HTTP
    public import HTTP_Router_Interface
    public import Interface

    extension Google.YouTube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Tokens: Tokens.Interface, Sendable {
            public protocol Interface {
                func create(_ grant: Google.YouTube.Token.Grant) async throws(Google.YouTube.Failure) -> Google.YouTube.Token
            }
        }
    }

    extension Google.YouTube.Tokens: HTTP.Interface {}
#endif
