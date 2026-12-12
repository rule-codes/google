#if Youtube
    public import Google_Youtube

    extension Google.Youtube.Comment.Thread {
        public static func invented(_ number: Cardinal, on video: Google.Youtube.Video.ID) -> Self {
            let id = "thread-\(number)"
            return Self(
                snippet: .init(
                    channel: Google.Youtube.Channel.invented.id,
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
                            channel: .init(value: Google.Youtube.Channel.invented.id),
                            parent: id
                        )
                    )
                ])
            )
        }
    }
#endif
