public import IETF_RFC_6750
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: JSON.Coded, Sendable, Hashable {
        public var accessToken: String
        public var refreshToken: String?
        public var expiresIn: Int?

        public init(accessToken: String, refreshToken: String? = nil, expiresIn: Int? = nil) {
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.expiresIn = expiresIn
        }
    }
}

extension Google.YouTube.Token {
    public var bearer: IETF.RFC.`6750`.Bearer? {
        try? IETF.RFC.`6750`.Bearer(token: accessToken)
    }
}
