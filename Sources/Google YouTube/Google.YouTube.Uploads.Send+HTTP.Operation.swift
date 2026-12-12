#if YouTube
    import Coder
    public import HTTP
    import HTTP_Router
    public import HTTP_Router_Interface
    import IETF_RFC_9110

    extension Google.YouTube.Uploads.Send: HTTP.Operation {
        public static var route: HTTP.Route<Input> {
            .put
            HTTP.Target.Value().map(to: Google.YouTube.Upload.init(address:), from: \.address)
            HTTP.Header.Field<Google.YouTube.Upload.Range>(Google.YouTube.Upload.Range.field)
            Google.YouTube.Upload.Bytes()
        }
    }
#endif
