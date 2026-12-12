#if Youtube
    public import Byte
    public import Coder
    public import HTTP
    public import HTTP_Router
    public import IETF_RFC_9110

    extension Google.Youtube.Upload {
        @frozen public struct Bytes: Sendable, Hashable {
            public init() {}
        }
    }

    extension Google.Youtube.Upload.Bytes: Coding {
        public typealias Input = HTTP.Router.Request

        public typealias Output = [Byte]

        public typealias Buffer = HTTP.Router.Request

        public typealias Failure = HTTP.Router.Error

        public typealias Body = Never

        public func parse(_ input: inout HTTP.Router.Request) throws(HTTP.Router.Error) -> [Byte] {
            let bytes = input.content ?? []
            input.content = nil
            return bytes
        }

        public func serialize(_ output: [Byte], into buffer: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
            buffer.content = output
        }
    }
#endif
