#if Youtube
    public import Google_Youtube
    import Synchronization

    extension Google.Youtube {
        public final class Holding: Sendable {
            public let channel: Google.Youtube.Channel
            public let refresh: String
            let state: Mutex<State>

            public init(
                channel: Google.Youtube.Channel = .invented,
                refresh: String = "refresh-invented",
                videos: [Google.Youtube.Video] = [],
                threads: [Google.Youtube.Comment.Thread] = []
            ) {
                self.channel = channel
                self.refresh = refresh
                self.state = Mutex(State(videos: videos, threads: threads))
            }
        }
    }

    extension Google.Youtube.Holding {
        public var videos: [Google.Youtube.Video] { state.withLock { $0.videos } }

        public static var access: String { "access-invented" }

        static func address(_ number: Int) -> IETF.RFC.`3986`.URI {
            IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com/upload/youtube/v3/videos?uploadType=resumable&upload_id=\(number)")
        }

        func authorized(_ access: IETF.RFC.`6750`.Bearer) throws(Google.Youtube.Failure) {
            guard access.token == Self.access else {
                throw .refused(Google.Youtube.Error(reason: "authError", message: "Invalid Credentials"), .unauthorized)
            }
        }
    }
#endif
