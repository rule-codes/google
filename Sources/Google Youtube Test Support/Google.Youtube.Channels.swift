#if Youtube
    public import Google_Youtube

    extension Google.Youtube.Channels {
        public static func holding(_ held: Google.Youtube.Holding) -> Self {
            Self(mine: { input throws(Google.Youtube.Failure) in
                try held.authorized(input.access)
                return Google.Youtube.List(items: [held.channel])
            })
        }
    }
#endif
