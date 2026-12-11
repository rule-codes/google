public import Google_YouTube
import IETF_RFC_9110
import Synchronization

extension Google.YouTube.Tokens {
    public static func holding(_ held: Google.YouTube.Holding) -> Self {
        Self(create: { input throws(Google.YouTube.Failure) in
            let grant = input.grant
            guard grant.clientId == Google.YouTube.Credential.invented.id, grant.clientSecret == Google.YouTube.Credential.invented.secret else {
                throw .refused(Google.YouTube.Error(reason: "invalid_client", message: "Unauthorized"), .unauthorized)
            }
            switch grant.grantType {
            case .code where grant.code == "code-invented":
                return Google.YouTube.Token(accessToken: Google.YouTube.Holding.access, refreshToken: held.refresh, expiresIn: 3599)

            case .refresh where grant.refreshToken == held.refresh:
                return Google.YouTube.Token(accessToken: Google.YouTube.Holding.access, expiresIn: 3599)

            default:
                throw .refused(Google.YouTube.Error(reason: "invalid_grant", message: "Token has been expired or revoked."), .badRequest)
            }
        })
    }
}

extension Google.YouTube.Channels {
    public static func holding(_ held: Google.YouTube.Holding) -> Self {
        Self(mine: { input throws(Google.YouTube.Failure) in
            try held.authorized(input.access)
            return Google.YouTube.List(items: [held.channel])
        })
    }
}

extension Google.YouTube.Videos {
    public static func holding(_ held: Google.YouTube.Holding) -> Self {
        Self(
            retrieve: { input throws(Google.YouTube.Failure) in
                try held.authorized(input.access)
                return Google.YouTube.List(items: held.state.withLock { $0.videos.filter { $0.id == input.id } })
            },
            update: { input throws(Google.YouTube.Failure) in
                try held.authorized(input.access)
                let video = held.state.withLock { state -> Google.YouTube.Video? in
                    guard let index = state.videos.firstIndex(where: { $0.id == input.video.id }) else { return nil }
                    var status = state.videos[index].status ?? .init()
                    status.privacyStatus = input.video.status?.privacyStatus ?? status.privacyStatus
                    status.selfDeclaredMadeForKids = input.video.status?.selfDeclaredMadeForKids ?? status.selfDeclaredMadeForKids
                    status.embeddable = input.video.status?.embeddable ?? status.embeddable
                    state.videos[index].status = status
                    return state.videos[index]
                }
                guard let video else {
                    throw .refused(Google.YouTube.Error(reason: "videoNotFound", message: "The video was not found."), .notFound)
                }
                return video
            }
        )
    }
}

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
                        guard size == upload.size, first == upload.received, last - first + 1 == input.bytes.count, last < size else {
                            throw .refused(Google.YouTube.Error(reason: "badContent", message: "The range does not follow the bytes held."), .badRequest)
                        }
                        upload.received = last + 1
                    }
                    if upload.received == upload.size {
                        let video = Google.YouTube.Video(
                            id: Google.YouTube.Video.ID("video-\(index + 1)"),
                            snippet: upload.details.snippet,
                            status: .init(uploadStatus: .uploaded, privacyStatus: upload.details.status.privacyStatus)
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

extension Google.YouTube.Comments {
    public static func holding(_ held: Google.YouTube.Holding) -> Self {
        Self(list: { input throws(Google.YouTube.Failure) in
            let query = input.query
            guard query.key == "key-invented" else {
                throw .refused(Google.YouTube.Error(reason: "badRequest", message: "API key not valid."), .badRequest)
            }
            let threads = held.state.withLock { state in state.threads.filter { $0.snippet.videoId == query.videoId } }
            let start = query.pageToken.flatMap(Int.init) ?? 0
            let count = Int(clamping: query.maxResults ?? 20)
            let rest = threads.dropFirst(start)
            return Google.YouTube.List(items: Array(rest.prefix(count)), nextPageToken: rest.count > count ? "\(start + count)" : nil)
        })
    }
}
