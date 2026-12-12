#if Youtube
    public import Google_Youtube

    extension Google.Youtube.Video {
        public static func invented(_ number: Cardinal) -> Self {
            Self(id: ID("video-\(number)"), status: .init(upload: .uploaded, privacy: .private))
        }
    }
#endif
