#if Youtube
    public import JSON

    extension Google.Youtube.Video.Status {
        @frozen public enum Privacy: String, Sendable, Hashable {
            case `private`
            case `public`
            case unlisted
        }
    }

    extension Google.Youtube.Video.Status.Privacy: JSON.Coded {}
#endif
