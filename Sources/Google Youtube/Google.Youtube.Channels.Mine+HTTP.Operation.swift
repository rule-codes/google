#if Youtube
    public import HTTP
    import HTTP_Router
    public import HTTP_Router_Interface
    public import HTTP_Router_JSON
    import IETF_RFC_9110

    extension Google.Youtube.Channels.Mine: HTTP.Operation {
        public static var route: HTTP.Route<Input> {
            .get
            "youtube/v3/channels"
            Google.Youtube.query("part", "snippet")
            Google.Youtube.query("mine", "true")
            HTTP.Bearer()
        }
    }
#endif
