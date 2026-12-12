#if YouTube
    public import Google_YouTube
    import Synchronization

    extension Google.YouTube {
        public final class Holding: Sendable {
            public let channel: Google.YouTube.Channel
            public let refresh: String
            let state: Mutex<State>

            public init(
                channel: Google.YouTube.Channel = .invented,
                refresh: String = "refresh-invented",
                videos: [Google.YouTube.Video] = [],
                threads: [Google.YouTube.Comment.Thread] = []
            ) {
                self.channel = channel
                self.refresh = refresh
                self.state = Mutex(State(videos: videos, threads: threads))
            }
        }
    }

    extension Google.YouTube.Holding {
        public var videos: [Google.YouTube.Video] { state.withLock { $0.videos } }

        public static var access: String { "access-invented" }

        static func address(_ number: Int) -> IETF.RFC.`3986`.URI {
            IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com/upload/youtube/v3/videos?uploadType=resumable&upload_id=\(number)")
        }

        func authorized(_ access: IETF.RFC.`6750`.Bearer) throws(Google.YouTube.Failure) {
            guard access.token == Self.access else {
                throw .refused(Google.YouTube.Error(reason: "authError", message: "Invalid Credentials"), .unauthorized)
            }
        }
    }
#endif
