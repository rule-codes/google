public import Form
public import Form_Macros
public import IETF_RFC_3986

extension Google.YouTube.Token {
    @Form(keys: .snake)
    @frozen public struct Grant: Form.Coded, Sendable, Hashable {
        public var grantType: Kind
        public var code: String?
        public var redirectUri: IETF.RFC.`3986`.URI?
        public var refreshToken: String?
        public var clientId: String
        public var clientSecret: String

        public init(
            grantType: Kind,
            code: String?,
            redirectUri: IETF.RFC.`3986`.URI?,
            refreshToken: String?,
            clientId: String,
            clientSecret: String
        ) {
            self.grantType = grantType
            self.code = code
            self.redirectUri = redirectUri
            self.refreshToken = refreshToken
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension Google.YouTube.Token.Grant {
    public static func code(_ code: String, redirect: IETF.RFC.`3986`.URI, credential: Google.YouTube.Credential) -> Self {
        Self(grantType: .code, code: code, redirectUri: redirect, refreshToken: nil, clientId: credential.id, clientSecret: credential.secret)
    }

    public static func refresh(_ token: String, credential: Google.YouTube.Credential) -> Self {
        Self(grantType: .refresh, code: nil, redirectUri: nil, refreshToken: token, clientId: credential.id, clientSecret: credential.secret)
    }
}
