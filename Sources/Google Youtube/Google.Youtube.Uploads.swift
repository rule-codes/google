#if Youtube
    public import Byte
    public import HTTP
    public import HTTP_Router_Interface
    public import IETF_RFC_6750
    public import Interface

    extension Google.Youtube {
        @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
        @frozen public struct Uploads: Uploads.Interface, Sendable {
            public protocol Interface {
                func start(
                    _ video: Google.Youtube.Video.Details,
                    size: Int,
                    type: String,
                    access: IETF.RFC.`6750`.Bearer
                ) async throws(Google.Youtube.Failure) -> Google.Youtube.Upload

                func send(
                    _ upload: Google.Youtube.Upload,
                    range: Google.Youtube.Upload.Range,
                    bytes: [Byte]
                ) async throws(Google.Youtube.Failure) -> Google.Youtube.Upload.Progress
            }
        }
    }

    extension Google.Youtube.Uploads: HTTP.Interface {}
#endif
