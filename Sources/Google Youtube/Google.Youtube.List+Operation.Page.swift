#if Youtube
    public import Operation
    public import Operation_Walk

    extension Google.Youtube.List: Operation.Page where Item == Google.Youtube.Comment.Thread {
        public var elements: [Item] { items }

        public func next(after query: Google.Youtube.Comment.Query) -> Google.Youtube.Comment.Query? {
            guard let token, !token.isEmpty else { return nil }
            var next = query
            next.pageToken = token
            return next
        }
    }
#endif
