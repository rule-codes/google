#if YouTube
    public import Google_YouTube

    extension Google.YouTube.Channel {
        public static var invented: Self { Self(id: "UC-invented", snippet: .init(title: "Lantern")) }
    }
#endif
