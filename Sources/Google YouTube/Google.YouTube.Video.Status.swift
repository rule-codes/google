public import JSON
public import JSON_Macros

extension Google.YouTube.Video {
    @Coded(nulls: .omitted)
    public struct Status: JSON.Coded, Sendable, Hashable {
        public var uploadStatus: Upload?
        public var privacyStatus: Privacy?
        public var rejectionReason: String?
        public var failureReason: String?
        public var selfDeclaredMadeForKids: Bool?
        public var embeddable: Bool?

        public init(
            uploadStatus: Upload? = nil,
            privacyStatus: Privacy? = nil,
            rejectionReason: String? = nil,
            failureReason: String? = nil,
            selfDeclaredMadeForKids: Bool? = nil,
            embeddable: Bool? = nil
        ) {
            self.uploadStatus = uploadStatus
            self.privacyStatus = privacyStatus
            self.rejectionReason = rejectionReason
            self.failureReason = failureReason
            self.selfDeclaredMadeForKids = selfDeclaredMadeForKids
            self.embeddable = embeddable
        }
    }
}
