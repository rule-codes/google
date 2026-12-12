#if YouTube
    public import Operation
    public import Operation_Walk

    extension Google.YouTube.List: Operation.Page where Item == Google.YouTube.Comment.Thread {
        public var elements: [Item] { items }

        public func next(after query: Google.YouTube.Comment.Query) -> Google.YouTube.Comment.Query? {
            guard let token, !token.isEmpty else { return nil }
            var next = query
            next.pageToken = token
            return next
        }
    }
#endif
