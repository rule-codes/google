import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(nulls: .omitted)
    public struct List<Item: JSON.Coded & Hashable & Sendable>: JSON.Coded, Hashable, Sendable {
        @Absent([])
        public var items: [Item]
        public var nextPageToken: String?

        public init(items: [Item], nextPageToken: String? = nil) {
            self.items = items
            self.nextPageToken = nextPageToken
        }
    }
}
