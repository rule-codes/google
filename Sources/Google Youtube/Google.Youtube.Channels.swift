#if Youtube
    public import HTTP
    public import HTTP_Router_Interface
    public import IETF_RFC_6750
    public import Interface

    extension Google.Youtube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Channels: Channels.Interface, Sendable {
            public protocol Interface {
                func mine(
                    access: IETF.RFC.`6750`.Bearer
                ) async throws(Google.Youtube.Failure) -> Google.Youtube.List<Google.Youtube.Channel>
            }
        }
    }

    extension Google.Youtube.Channels: HTTP.Interface {}
#endif
