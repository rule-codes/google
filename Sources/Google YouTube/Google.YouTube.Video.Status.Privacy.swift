#if YouTube
    public import JSON

    extension Google.YouTube.Video.Status {
        @frozen public enum Privacy: String, Sendable, Hashable {
            case `private`
            case `public`
            case unlisted
        }
    }

    extension Google.YouTube.Video.Status.Privacy: JSON.Coded {}
#endif
