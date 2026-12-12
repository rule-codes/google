#if Youtube
    public import HTTP
    import HTTP_Router
    import HTTP_Router_Form
    public import HTTP_Router_Interface
    public import HTTP_Router_JSON
    import IETF_RFC_9110

    extension Google.Youtube.Comments.List: HTTP.Operation {
        public static var route: HTTP.Route<Input> {
            .get
            "youtube/v3/commentThreads"
            Google.Youtube.query("part", "snippet,replies")
            Google.Youtube.query("order", "relevance")
            Google.Youtube.query("textFormat", "plainText")
            HTTP.Query.form(Google.Youtube.Comment.Query.self)
        }
    }
#endif
