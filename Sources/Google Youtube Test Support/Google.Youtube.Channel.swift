#if Youtube
    public import Google_Youtube

    extension Google.Youtube.Channel {
        public static var invented: Self { Self(id: "UC-invented", snippet: .init(title: "Lantern")) }
    }
#endif
