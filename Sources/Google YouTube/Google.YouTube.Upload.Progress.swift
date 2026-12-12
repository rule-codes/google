#if YouTube
    extension Google.YouTube.Upload {
        @frozen public enum Progress: Sendable, Hashable {
            case received(Int)
            case done(Google.YouTube.Video)
        }
    }
#endif
