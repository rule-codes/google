#if YouTube
    public import Google_YouTube
    import Synchronization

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
                        status.privacy = input.video.status?.privacy ?? status.privacy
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
#endif
