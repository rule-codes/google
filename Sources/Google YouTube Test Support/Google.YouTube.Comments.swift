#if YouTube
    public import Google_YouTube
    import Synchronization

    extension Google.YouTube.Comments {
        public static func holding(_ held: Google.YouTube.Holding) -> Self {
            Self(list: { input throws(Google.YouTube.Failure) in
                let query = input.query
                guard query.key == "key-invented" else {
                    throw .refused(Google.YouTube.Error(reason: "badRequest", message: "API key not valid."), .badRequest)
                }
                let threads = held.state.withLock { state in state.threads.filter { $0.snippet.video == query.videoId } }
                let start = query.pageToken.flatMap(Int.init) ?? 0
                let count = Int(clamping: query.maxResults ?? 20)
                let rest = threads.dropFirst(start)
                return Google.YouTube.List(items: Array(rest.prefix(count)), token: rest.count > count ? "\(start + count)" : nil)
            })
        }
    }
#endif
