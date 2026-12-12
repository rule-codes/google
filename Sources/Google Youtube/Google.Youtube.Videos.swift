#if Youtube
    public import HTTP
    public import HTTP_Router_Interface
    public import IETF_RFC_6750
    public import Interface

    extension Google.Youtube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Videos: Videos.Interface, Sendable {
            public protocol Interface {
                func retrieve(
                    id: Google.Youtube.Video.ID,
                    access: IETF.RFC.`6750`.Bearer
                ) async throws(Google.Youtube.Failure) -> Google.Youtube.List<Google.Youtube.Video>

                func update(
                    _ video: Google.Youtube.Video,
                    access: IETF.RFC.`6750`.Bearer
                ) async throws(Google.Youtube.Failure) -> Google.Youtube.Video
            }
        }
    }

    extension Google.Youtube.Videos: HTTP.Interface {}
#endif
