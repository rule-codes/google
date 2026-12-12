#if Youtube
    public import Interface
    public import Interface_Walk

    extension Google.Youtube.List: Interface.Page where Item == Google.Youtube.Comment.Thread {
        public var elements: [Item] { items }

        public func next(after query: Google.Youtube.Comment.Query) -> Google.Youtube.Comment.Query? {
            guard let token, !token.isEmpty else { return nil }
            var next = query
            next.pageToken = token
            return next
        }
    }
#endif
