#if YouTube
    public import Google_YouTube

    extension Google.YouTube.Credential {
        public static var invented: Self { Self(id: "client-invented", secret: "secret-invented") }
    }
#endif
