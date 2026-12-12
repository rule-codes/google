#if Youtube
    public import IETF_RFC_9110

    extension Google.Youtube {
        @frozen public enum Failure: Swift.Error, Hashable, Sendable {
            case refused(Google.Youtube.Error, IETF.RFC.`9110`.Status)
            case unreachable
            case unreadable
        }
    }
#endif
