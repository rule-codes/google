#if Youtube
    public import Google_Youtube

    extension Google.Youtube.API {
        public static func holding(_ channel: Google.Youtube.Holding) -> Self {
            Self(
                tokens: .holding(channel),
                channels: .holding(channel),
                videos: .holding(channel),
                uploads: .holding(channel),
                comments: .holding(channel)
            )
        }

        public static func served(_ api: Google.Youtube.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
            { request in await HTTP.answer(request, with: api) }
        }
    }
#endif
