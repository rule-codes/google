#if YouTube
    public import Form
    public import JSON

    extension Google.YouTube.Video {
        @frozen public struct ID: RawRepresentable, Hashable, Sendable {
            public let rawValue: String

            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }

    extension Google.YouTube.Video.ID: LosslessStringConvertible {
        public init(_ description: String) {
            self.init(rawValue: description)
        }

        public var description: String { rawValue }
    }

    extension Google.YouTube.Video.ID: ExpressibleByStringLiteral {
        public init(stringLiteral value: String) {
            self.init(rawValue: value)
        }
    }

    extension Google.YouTube.Video.ID: JSON.Coded, Form.Coded {}
#endif
