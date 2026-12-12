#if YouTube
    public import HTTP
    public import HTTP_Router_Interface
    public import IETF_RFC_6750
    public import Interface

    extension Google.YouTube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Channels: Channels.Interface, Sendable {
            public protocol Interface {
                func mine(
                    access: IETF.RFC.`6750`.Bearer
                ) async throws(Google.YouTube.Failure) -> Google.YouTube.List<Google.YouTube.Channel>
            }
        }
    }

    extension Google.YouTube.Channels: HTTP.Interface {}
#endif
