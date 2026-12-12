#if Youtube
    public import Google_Youtube
    import Synchronization

    extension Google.Youtube.Videos {
        public static func holding(_ held: Google.Youtube.Holding) -> Self {
            Self(
                retrieve: { input throws(Google.Youtube.Failure) in
                    try held.authorized(input.access)
                    return Google.Youtube.List(items: held.state.withLock { $0.videos.filter { $0.id == input.id } })
                },
                update: { input throws(Google.Youtube.Failure) in
                    try held.authorized(input.access)
                    let video = held.state.withLock { state -> Google.Youtube.Video? in
                        guard let index = state.videos.firstIndex(where: { $0.id == input.video.id }) else { return nil }
                        var status = state.videos[index].status ?? .init()
                        status.privacy = input.video.status?.privacy ?? status.privacy
                        status.selfDeclaredMadeForKids = input.video.status?.selfDeclaredMadeForKids ?? status.selfDeclaredMadeForKids
                        status.embeddable = input.video.status?.embeddable ?? status.embeddable
                        state.videos[index].status = status
                        return state.videos[index]
                    }
                    guard let video else {
                        throw .refused(Google.Youtube.Error(reason: "videoNotFound", message: "The video was not found."), .notFound)
                    }
                    return video
                }
            )
        }
    }
#endif
