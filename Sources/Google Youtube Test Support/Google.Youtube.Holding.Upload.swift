#if Youtube
    public import Google_Youtube

    extension Google.Youtube.Holding {
        struct Upload: Sendable {
            let details: Google.Youtube.Video.Details
            let size: Int
            var received: Int = 0
            var video: Google.Youtube.Video?
        }
    }
#endif
