#if YouTube
    public import Google_YouTube

    extension Google.YouTube.Comment.Thread {
        public static func invented(_ number: Cardinal, on video: Google.YouTube.Video.ID) -> Self {
            let id = "thread-\(number)"
            return Self(
                snippet: .init(
                    channel: Google.YouTube.Channel.invented.id,
                    video: video,
                    comment: .init(
                        id: id,
                        snippet: .init(text: "Comment \(number)", author: "Sam", channel: .init(value: "UC-sam"), likes: number)
                    )
                ),
                replies: .init(comments: [
                    .init(
                        id: id + ".reply",
                        snippet: .init(
                            text: "Thanks",
                            author: "Lantern",
                            channel: .init(value: Google.YouTube.Channel.invented.id),
                            parent: id
                        )
                    )
                ])
            )
        }
    }
#endif
