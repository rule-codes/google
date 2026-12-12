#if YouTube
    public import Google_YouTube
    import Synchronization

    extension Google.YouTube.Uploads {
        public static func holding(_ held: Google.YouTube.Holding) -> Self {
            Self(
                start: { input throws(Google.YouTube.Failure) in
                    try held.authorized(input.access)
                    let number = held.state.withLock { state in
                        state.uploads.append(.init(details: input.video, size: input.size))
                        return state.uploads.count
                    }
                    return Google.YouTube.Upload(address: Google.YouTube.Holding.address(number))
                },
                send: { input throws(Google.YouTube.Failure) in
                    try held.state.withLock { state throws(Google.YouTube.Failure) in
                        guard let index = state.uploads.indices.first(where: { Google.YouTube.Holding.address($0 + 1) == input.upload.address }) else {
                            throw .refused(Google.YouTube.Error(reason: "notFound", message: "No such upload."), .notFound)
                        }
                        var upload = state.uploads[index]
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
                            state.videos.append(video)
                        }
                        state.uploads[index] = upload
                        return upload.video.map(Google.YouTube.Upload.Progress.done) ?? .received(upload.received)
                    }
                }
            )
        }
    }
#endif
