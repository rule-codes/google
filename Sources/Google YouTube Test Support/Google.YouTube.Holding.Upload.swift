#if YouTube
    public import Google_YouTube

    extension Google.YouTube.Holding {
        struct Upload: Sendable {
            let details: Google.YouTube.Video.Details
            let size: Int
            var received: Int = 0
            var video: Google.YouTube.Video?
        }
    }
#endif
