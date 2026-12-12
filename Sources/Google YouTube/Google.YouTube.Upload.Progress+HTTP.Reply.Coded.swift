#if YouTube
    import Byte
    public import Coder
    public import HTTP
    public import HTTP_Router
    public import HTTP_Router_Interface
    public import HTTP_Router_Reply
    public import IETF_RFC_9110
    import JSON

    extension Google.YouTube.Upload.Progress: HTTP.Reply.Coded {
        public static var reply: Reply { Reply() }
    }

    extension Google.YouTube.Upload.Progress {
        @frozen public struct Reply: Sendable {
            public init() {}
        }
    }

    extension Google.YouTube.Upload.Progress.Reply {
        static var range: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Range") }
    }

    extension Google.YouTube.Upload.Progress.Reply: Coding {
        public typealias Input = HTTP.Router.Response

        public typealias Output = Google.YouTube.Upload.Progress

        public typealias Buffer = HTTP.Router.Response

        public typealias Failure = HTTP.Router.Error

        public typealias Body = Never

        public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Google.YouTube.Upload.Progress {
            if input.status == .permanentRedirect {
                defer { input.headers.remove(Self.range) }
                guard let range = input.headers[Self.range].first?.text else { return .received(0) }
                guard range.hasPrefix("bytes=0-"), let last = Int(range.dropFirst(8)) else { throw .malformed }
                return .received(last + 1)
            }
            guard input.status.isSuccessful else { throw .mismatch }
            guard let content = input.content else { throw .malformed }
            let video: Google.YouTube.Video
            do throws(JSON.Error) {
                video = try Google.YouTube.Video.coder.parse(content.span)
            } catch {
                throw .malformed
            }
            input.content = nil
            return .done(video)
        }

        public func serialize(_ output: Google.YouTube.Upload.Progress, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
            switch output {
            case .received(let count):
                buffer.status = .permanentRedirect
                buffer.headers.remove(Self.range)
                if count > 0 { buffer.headers.append(HTTP.Field(name: Self.range, value: .init(unchecked: "bytes=0-\(count - 1)"))) }

            case .done(let video):
                var text: [UInt8] = []
                do throws(JSON.Error) {
                    try Google.YouTube.Video.coder.serialize(video, into: &text)
                } catch {
                    throw .unprintable
                }
                buffer.status = .ok
                buffer.headers.remove(.contentType)
                buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
                buffer.content = text.map(Byte.init(bitPattern:))
            }
        }
    }
#endif
