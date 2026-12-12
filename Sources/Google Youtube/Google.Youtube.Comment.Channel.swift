#if Youtube
    extension Google.Youtube.Comment {
        @frozen
        public enum Channel: Sendable, Hashable {
            case owner
            case other
        }
    }
#endif
