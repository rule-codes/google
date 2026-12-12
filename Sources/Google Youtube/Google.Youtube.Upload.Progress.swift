#if Youtube
    extension Google.Youtube.Upload {
        @frozen public enum Progress: Sendable, Hashable {
            case received(Int)
            case done(Google.Youtube.Video)
        }
    }
#endif
