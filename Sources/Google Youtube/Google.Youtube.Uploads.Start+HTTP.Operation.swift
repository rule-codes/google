#if Youtube
    public import HTTP
    import HTTP_Router
    public import HTTP_Router_Interface
    import HTTP_Router_JSON
    import IETF_RFC_9110

    extension Google.Youtube.Uploads.Start: HTTP.Operation {
        public static var route: HTTP.Route<Input> {
            .post
            "upload/youtube/v3/videos"
            Google.Youtube.query("uploadType", "resumable")
            Google.Youtube.query("part", "snippet,status")
            HTTP.Body.json(Google.Youtube.Video.Details.self)
            HTTP.Header.Field<Int>(Google.Youtube.Upload.length)
            HTTP.Header.Field<String>(Google.Youtube.Upload.type)
            HTTP.Bearer()
        }
    }
#endif
