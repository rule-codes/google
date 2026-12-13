#if YouTube
    public import Google_YouTube

    extension Google.YouTube.Comments {
        public static func holding(_ held: Google.YouTube.Holding) -> Self {
            Self(list: { input throws(Google.YouTube.Failure) in try await held.list(input) })
        }
    }
#endif
