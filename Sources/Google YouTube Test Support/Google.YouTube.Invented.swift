public import Google_YouTube

extension Google.YouTube.Credential {
    public static var invented: Self { Self(id: "client-invented", secret: "secret-invented") }
}

extension Google.YouTube.Channel {
    public static var invented: Self { Self(id: "UC-invented", snippet: .init(title: "Lantern")) }
}

extension Google.YouTube.Video {
    public static func invented(_ number: Int) -> Self {
        Self(id: ID("video-\(number)"), status: .init(uploadStatus: .uploaded, privacyStatus: .private))
    }
}

extension Google.YouTube.Comment.Thread {
    public static func invented(_ number: Int, on video: Google.YouTube.Video.ID) -> Self {
        let id = "thread-\(number)"
        return Self(
            snippet: .init(
                channelId: Google.YouTube.Channel.invented.id,
                videoId: video,
                topLevelComment: .init(
                    id: id,
                    snippet: .init(textOriginal: "Comment \(number)", authorDisplayName: "Sam", authorChannelId: .init(value: "UC-sam"), likeCount: number)
                )
            ),
            replies: .init(comments: [
                .init(
                    id: id + ".reply",
                    snippet: .init(
                        textOriginal: "Thanks",
                        authorDisplayName: "Lantern",
                        authorChannelId: .init(value: Google.YouTube.Channel.invented.id),
                        parentId: id
                    )
                )
            ])
        )
    }
}
