#if YouTube
    public import HTTP
    import HTTP_Router
    public import HTTP_Router_Interface
    import HTTP_Router_JSON
    import IETF_RFC_9110

    extension Google.YouTube.Uploads.Start: HTTP.Operation {
        public static var route: HTTP.Route<Input> {
            .post
            "upload/youtube/v3/videos"
            Google.YouTube.query("uploadType", "resumable")
            Google.YouTube.query("part", "snippet,status")
            HTTP.Body.json(Google.YouTube.Video.Details.self)
            HTTP.Header.Field<Int>(Google.YouTube.Upload.length)
            HTTP.Header.Field<String>(Google.YouTube.Upload.type)
            HTTP.Bearer()
        }
    }
#endif
