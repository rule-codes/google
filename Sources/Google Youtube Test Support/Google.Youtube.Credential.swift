#if Youtube
    public import Google_Youtube

    extension Google.Youtube.Credential {
        public static var invented: Self { Self(id: "client-invented", secret: "secret-invented") }
    }
#endif
