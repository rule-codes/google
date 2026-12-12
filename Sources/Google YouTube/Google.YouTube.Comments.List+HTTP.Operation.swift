#if YouTube
    public import HTTP
    import HTTP_Router
    import HTTP_Router_Form
    public import HTTP_Router_Interface
    public import HTTP_Router_JSON
    import IETF_RFC_9110

    extension Google.YouTube.Comments.List: HTTP.Operation {
        public static var route: HTTP.Route<Input> {
            .get
            "youtube/v3/commentThreads"
            Google.YouTube.query("part", "snippet,replies")
            Google.YouTube.query("order", "relevance")
            Google.YouTube.query("textFormat", "plainText")
            HTTP.Query.form(Google.YouTube.Comment.Query.self)
        }
    }
#endif
