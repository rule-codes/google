#if Youtube
    public import Google_Youtube
    import Synchronization

    extension Google.Youtube.Comments {
        public static func holding(_ held: Google.Youtube.Holding) -> Self {
            Self(list: { input throws(Google.Youtube.Failure) in
                let query = input.query
                guard query.key == "key-invented" else {
                    throw .refused(Google.Youtube.Error(reason: "badRequest", message: "API key not valid."), .badRequest)
                }
                let threads = held.state.withLock { state in state.threads.filter { $0.snippet.video == query.videoId } }
                let start = query.pageToken.flatMap(Int.init) ?? 0
                let count = Int(clamping: query.maxResults ?? 20)
                let rest = threads.dropFirst(start)
                return Google.Youtube.List(items: Array(rest.prefix(count)), token: rest.count > count ? "\(start + count)" : nil)
            })
        }
    }
#endif
