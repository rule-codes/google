#if YouTube
    public import Google_YouTube

    extension Google.YouTube.Holding {
        struct State: Sendable {
            var videos: [Google.YouTube.Video]
            var threads: [Google.YouTube.Comment.Thread]
            var uploads: [Upload] = []
            var grants = 0
        }
    }
#endif
