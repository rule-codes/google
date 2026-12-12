#if Youtube
    public import Form
    public import JSON

    extension Google.Youtube.Video {
        @frozen public struct ID: RawRepresentable, Hashable, Sendable {
            public let rawValue: String

            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }

    extension Google.Youtube.Video.ID: LosslessStringConvertible {
        public init(_ description: String) {
            self.init(rawValue: description)
        }

        public var description: String { rawValue }
    }

    extension Google.Youtube.Video.ID: ExpressibleByStringLiteral {
        public init(stringLiteral value: String) {
            self.init(rawValue: value)
        }
    }

    extension Google.Youtube.Video.ID: JSON.Coded, Form.Coded {}
#endif
