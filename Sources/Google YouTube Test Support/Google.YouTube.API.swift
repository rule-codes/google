#if YouTube
    public import Google_YouTube

    extension Google.YouTube.API {
        public static func holding(_ channel: Google.YouTube.Holding) -> Self {
            Self(
                tokens: .holding(channel),
                channels: .holding(channel),
                videos: .holding(channel),
                uploads: .holding(channel),
                comments: .holding(channel)
            )
        }

        public static func served(_ api: Google.YouTube.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
            { request in await HTTP.answer(request, with: api) }
        }
    }
#endif
