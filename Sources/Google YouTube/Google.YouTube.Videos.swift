#if YouTube
    public import HTTP
    public import HTTP_Router_Interface
    public import IETF_RFC_6750
    public import Interface

    extension Google.YouTube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Videos: Videos.Interface, Sendable {
            public protocol Interface {
                func retrieve(
                    id: Google.YouTube.Video.ID,
                    access: IETF.RFC.`6750`.Bearer
                ) async throws(Google.YouTube.Failure) -> Google.YouTube.List<Google.YouTube.Video>

                func update(
                    _ video: Google.YouTube.Video,
                    access: IETF.RFC.`6750`.Bearer
                ) async throws(Google.YouTube.Failure) -> Google.YouTube.Video
            }
        }
    }

    extension Google.YouTube.Videos: HTTP.Interface {}
#endif
