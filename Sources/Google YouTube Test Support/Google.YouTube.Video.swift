#if YouTube
    public import Google_YouTube

    extension Google.YouTube.Video {
        public static func invented(_ number: Cardinal) -> Self {
            Self(id: ID("video-\(number)"), status: .init(upload: .uploaded, privacy: .private))
        }
    }
#endif
