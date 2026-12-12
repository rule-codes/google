#if Youtube
    public import HTTP
    public import HTTP_Router_Interface
    public import Interface

    extension Google.Youtube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Tokens: Tokens.Interface, Sendable {
            public protocol Interface {
                func create(_ grant: Google.Youtube.Token.Grant) async throws(Google.Youtube.Failure) -> Google.Youtube.Token
            }
        }
    }

    extension Google.Youtube.Tokens: HTTP.Interface {}
#endif
