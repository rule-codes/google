#if Youtube
    import Byte
    public import Coder
    public import HTTP
    public import HTTP_Router
    public import HTTP_Router_Interface
    public import HTTP_Router_Reply
    import IETF_RFC_3986
    public import IETF_RFC_9110

    extension Google.Youtube.Upload: HTTP.Reply.Coded {
        public static var reply: Reply { Reply() }
    }

    extension Google.Youtube.Upload {
        @frozen public struct Reply: Sendable {
            public init() {}
        }
    }

    extension Google.Youtube.Upload.Reply: Coding {
        public typealias Input = HTTP.Router.Response

        public typealias Output = Google.Youtube.Upload

        public typealias Buffer = HTTP.Router.Response

        public typealias Failure = HTTP.Router.Error

        public typealias Body = Never

        public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Google.Youtube.Upload {
            guard input.status.isSuccessful else { throw .mismatch }
            guard let location = input.headers[.location].first else { throw .malformed }
            let address: IETF.RFC.`3986`.URI
            do {
                address = try IETF.RFC.`3986`.URI(location.text)
            } catch {
                throw .malformed
            }
            input.headers.remove(.location)
            input.content = nil
            return Google.Youtube.Upload(address: address)
        }

        public func serialize(_ output: Google.Youtube.Upload, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
            buffer.status = .ok
            buffer.headers.remove(.location)
            buffer.headers.append(HTTP.Field(name: .location, value: .init(unchecked: output.address.value)))
        }
    }
#endif
