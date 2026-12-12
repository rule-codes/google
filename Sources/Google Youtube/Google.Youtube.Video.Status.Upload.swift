#if Youtube
    public import JSON

    extension Google.Youtube.Video.Status {
        @frozen public enum Upload: String, Sendable, Hashable {
            case deleted
            case failed
            case processed
            case rejected
            case uploaded
        }
    }

    extension Google.Youtube.Video.Status.Upload: JSON.Coded {}
#endif
