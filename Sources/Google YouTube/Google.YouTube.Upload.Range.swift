#if YouTube
    public import Cardinal
    public import IETF_RFC_9110

    extension Google.YouTube.Upload {
        @frozen public enum Range: Sendable, Hashable {
            case bytes(first: Int, last: Int, size: Int)
            case status(size: Int)
        }
    }

    extension Google.YouTube.Upload.Range {
        public init(_ offset: Cardinal, count: Cardinal, of size: Cardinal) {
            let first = Int(clamping: offset)
            self = .bytes(first: first, last: first + Int(clamping: count) - 1, size: Int(clamping: size))
        }

        public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Content-Range") }
    }

    extension Google.YouTube.Upload.Range: LosslessStringConvertible {
        public init?(_ description: String) {
            guard description.hasPrefix("bytes ") else { return nil }
            let parts = description.dropFirst(6).split(separator: "/", omittingEmptySubsequences: false)
            guard parts.count == 2, let size = Int(parts[1]) else { return nil }
            if parts[0] == "*" {
                self = .status(size: size)
                return
            }
            let bounds = parts[0].split(separator: "-", omittingEmptySubsequences: false)
            guard bounds.count == 2, let first = Int(bounds[0]), let last = Int(bounds[1]) else { return nil }
            self = .bytes(first: first, last: last, size: size)
        }

        public var description: String {
            switch self {
            case .bytes(let first, let last, let size): "bytes \(first)-\(last)/\(size)"
            case .status(let size): "bytes */\(size)"
            }
        }
    }
#endif
