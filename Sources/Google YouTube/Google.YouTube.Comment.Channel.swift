#if YouTube
    extension Google.YouTube.Comment {
        @frozen
        public enum Channel: Sendable, Hashable {
            case owner
            case other
        }
    }
#endif
