#if YouTube
    public import Byte
    public import HTTP
    public import HTTP_Router_Interface
    public import IETF_RFC_6750
    public import Interface

    extension Google.YouTube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Uploads: Uploads.Interface, Sendable {
            public protocol Interface {
                func start(
                    _ video: Google.YouTube.Video.Details,
                    size: Int,
                    type: String,
                    access: IETF.RFC.`6750`.Bearer
                ) async throws(Google.YouTube.Failure) -> Google.YouTube.Upload

                func send(
                    _ upload: Google.YouTube.Upload,
                    range: Google.YouTube.Upload.Range,
                    bytes: [Byte]
                ) async throws(Google.YouTube.Failure) -> Google.YouTube.Upload.Progress
            }
        }
    }

    extension Google.YouTube.Uploads: HTTP.Interface {}
#endif
