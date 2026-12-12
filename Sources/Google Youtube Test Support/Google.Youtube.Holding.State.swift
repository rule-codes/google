#if Youtube
    public import Google_Youtube

    extension Google.Youtube.Holding {
        struct State: Sendable {
            var videos: [Google.Youtube.Video]
            var threads: [Google.Youtube.Comment.Thread]
            var uploads: [Upload] = []
            var grants = 0
        }
    }
#endif
