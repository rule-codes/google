#if YouTube
    public import JSON

    extension Google.YouTube.Video.Status {
        @frozen public enum Upload: String, Sendable, Hashable {
            case deleted
            case failed
            case processed
            case rejected
            case uploaded
        }
    }

    extension Google.YouTube.Video.Status.Upload: JSON.Coded {}
#endif
