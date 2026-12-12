#if HTTPClient
    import Google_Youtube
    import Google_Youtube_HTTP_Client
    import Google_Youtube_Test_Support
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    extension Google.Youtube.Credential {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension Google.Youtube.Credential.Test.Integration {
        @Test
        func `the client sends a token call to OAuth's origin and every other call to the Data API's`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let held = Google.Youtube.Holding(videos: [.invented(1)])
            let fake = Google.Youtube.API.served(.holding(held))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let youtube = Google.Youtube.API(over: Google.Youtube.client(over: network))

            let access = try #require(try await youtube.tokens.create(.refresh(held.refresh, credential: .invented)).bearer)
            #expect(try await youtube.videos.retrieve(id: "video-1", access: access).items == [.invented(1)])
            let upload = try await youtube.uploads.start(.init(title: "T", description: "D"), size: 1, type: "video/mp4", access: access)
            _ = try await youtube.uploads.send(upload, range: .status(size: 1), bytes: [])

            let targets = asked.withLock { $0.map(\.target.reference) }
            #expect(
                targets == [
                    "https://oauth2.googleapis.com/token",
                    "https://www.googleapis.com/youtube/v3/videos?part=status&id=video-1",
                    "https://www.googleapis.com/upload/youtube/v3/videos?uploadType=resumable&part=snippet,status",
                    "https://www.googleapis.com/upload/youtube/v3/videos?uploadType=resumable&upload_id=1",
                ]
            )
        }
    }
#endif
