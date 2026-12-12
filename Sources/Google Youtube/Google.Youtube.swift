#if Youtube
    import Coder
    import HTTP
    import HTTP_Router
    import Map

    extension Google {
        public enum Youtube {}
    }

    extension Google.Youtube {
        static func query(
            _ name: String,
            _ value: String
        ) -> Map<String, Void, HTTP.Router.Error>.Coder<HTTP.Query.Field<String>> {
            HTTP.Query.Field<String>(name).map(
                to: { (text: consuming String) throws(HTTP.Router.Error) in
                    guard text == value else { throw .mismatch }
                },
                from: { (_: borrowing Void) throws(HTTP.Router.Error) -> String in value }
            )
        }
    }
#endif
