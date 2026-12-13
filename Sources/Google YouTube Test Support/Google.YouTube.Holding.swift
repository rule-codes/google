#if YouTube
    public import Google_YouTube

    extension Google.YouTube {
        public actor Holding {
            nonisolated public let channel: Google.YouTube.Channel
            nonisolated public let refresh: String
            public internal(set) var videos: [Google.YouTube.Video]
            var threads: [Google.YouTube.Comment.Thread]
            var uploads: [Upload] = []

            public init(
                channel: Google.YouTube.Channel = .invented,
                refresh: String = "refresh-invented",
                videos: [Google.YouTube.Video] = [],
                threads: [Google.YouTube.Comment.Thread] = []
            ) {
                self.channel = channel
                self.refresh = refresh
                self.videos = videos
                self.threads = threads
            }
        }
    }

    extension Google.YouTube.Holding {
        public static var access: String { "access-invented" }

        static func address(_ number: Int) -> IETF.RFC.`3986`.URI {
            IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com/upload/youtube/v3/videos?uploadType=resumable&upload_id=\(number)")
        }

        nonisolated func authorized(_ access: IETF.RFC.`6750`.Bearer) throws(Google.YouTube.Failure) {
            guard access.token == Self.access else {
                throw .refused(Google.YouTube.Error(reason: "authError", message: "Invalid Credentials"), .unauthorized)
            }
        }
    }

    extension Google.YouTube.Holding {
        func retrieve(_ input: Google.YouTube.Videos.Retrieve.Input) throws(Google.YouTube.Failure) -> Google.YouTube.List<Google.YouTube.Video> {
            try authorized(input.access)
            return Google.YouTube.List(items: videos.filter { $0.id == input.id })
        }

        func update(_ input: Google.YouTube.Videos.Update.Input) throws(Google.YouTube.Failure) -> Google.YouTube.Video {
            try authorized(input.access)
            guard let index = videos.firstIndex(where: { $0.id == input.video.id }) else {
                throw .refused(Google.YouTube.Error(reason: "videoNotFound", message: "The video was not found."), .notFound)
            }
            var status = videos[index].status ?? .init()
            status.privacy = input.video.status?.privacy ?? status.privacy
            status.selfDeclaredMadeForKids = input.video.status?.selfDeclaredMadeForKids ?? status.selfDeclaredMadeForKids
            status.embeddable = input.video.status?.embeddable ?? status.embeddable
            videos[index].status = status
            return videos[index]
        }
    }

    extension Google.YouTube.Holding {
        func start(_ input: Google.YouTube.Uploads.Start.Input) throws(Google.YouTube.Failure) -> Google.YouTube.Upload {
            try authorized(input.access)
            uploads.append(.init(details: input.video, size: input.size))
            return Google.YouTube.Upload(address: Self.address(uploads.count))
        }

        func send(_ input: Google.YouTube.Uploads.Send.Input) throws(Google.YouTube.Failure) -> Google.YouTube.Upload.Progress {
            guard let index = uploads.indices.first(where: { Self.address($0 + 1) == input.upload.address }) else {
                throw .refused(Google.YouTube.Error(reason: "notFound", message: "No such upload."), .notFound)
            }
            var upload = uploads[index]
            if let video = upload.video { return .done(video) }
            switch input.range {
            case .status:
                return .received(upload.received)

            case .bytes(let first, let last, let size):
                guard size == upload.size, first == upload.received, first <= last, last < size, (first...last).count == input.bytes.count else {
                    throw .refused(Google.YouTube.Error(reason: "badContent", message: "The range does not follow the bytes held."), .badRequest)
                }
                upload.received = last + 1
            }
            if upload.received == upload.size {
                let video = Google.YouTube.Video(
                    id: Google.YouTube.Video.ID("video-\(index + 1)"),
                    snippet: upload.details.snippet,
                    status: .init(upload: .uploaded, privacy: upload.details.status.privacy)
                )
                upload.video = video
                videos.append(video)
            }
            uploads[index] = upload
            return upload.video.map(Google.YouTube.Upload.Progress.done) ?? .received(upload.received)
        }
    }

    extension Google.YouTube.Holding {
        func list(_ input: Google.YouTube.Comments.List.Input) throws(Google.YouTube.Failure) -> Google.YouTube.List<Google.YouTube.Comment.Thread> {
            let query = input.query
            guard query.key == "key-invented" else {
                throw .refused(Google.YouTube.Error(reason: "badRequest", message: "API key not valid."), .badRequest)
            }
            let start = query.pageToken.flatMap(Int.init) ?? 0
            let count = Int(clamping: query.maxResults ?? 20)
            let rest = threads.filter { $0.snippet.video == query.videoId }.dropFirst(start)
            return Google.YouTube.List(items: Array(rest.prefix(count)), token: rest.count > count ? "\(start + count)" : nil)
        }
    }
#endif
