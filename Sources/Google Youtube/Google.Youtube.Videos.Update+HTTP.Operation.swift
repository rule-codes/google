#if Youtube
    public import HTTP
    import HTTP_Router
    public import HTTP_Router_Interface
    public import HTTP_Router_JSON
    import IETF_RFC_9110

    extension Google.Youtube.Videos.Update: HTTP.Operation {
        public static var route: HTTP.Route<Input> {
            .put
            "youtube/v3/videos"
            Google.Youtube.query("part", "status")
            HTTP.Body.json(Google.Youtube.Video.self)
            HTTP.Bearer()
        }
    }
#endif
