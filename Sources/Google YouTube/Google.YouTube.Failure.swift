#if YouTube
    public import IETF_RFC_9110

    extension Google.YouTube {
        @frozen public enum Failure: Swift.Error, Hashable, Sendable {
            case refused(Google.YouTube.Error, IETF.RFC.`9110`.Status)
            case unreachable
            case unreadable
        }
    }
#endif
