#if Youtube
    import Coder
    public import HTTP
    import HTTP_Router
    public import HTTP_Router_Interface
    import IETF_RFC_9110

    extension Google.Youtube.Uploads.Send: HTTP.Operation {
        public static var route: HTTP.Route<Input> {
            .put
            HTTP.Target.Value().map(to: Google.Youtube.Upload.init(address:), from: \.address)
            HTTP.Header.Field<Google.Youtube.Upload.Range>(Google.Youtube.Upload.Range.field)
            Google.Youtube.Upload.Bytes()
        }
    }
#endif
