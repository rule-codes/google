public import Form
public import Form_Macros
public import IETF_RFC_3986

extension Google.YouTube {
    @Form(keys: .snake)
    @frozen public struct Consent: Form.Coded, Sendable, Hashable {
        public var clientId: String
        public var redirectUri: IETF.RFC.`3986`.URI
        public var responseType: String
        public var scope: String
        public var accessType: String
        public var prompt: String
        public var includeGrantedScopes: Bool
        public var state: String

        public init(
            clientId: String,
            redirectUri: IETF.RFC.`3986`.URI,
            responseType: String,
            scope: String,
            accessType: String,
            prompt: String,
            includeGrantedScopes: Bool,
            state: String
        ) {
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.responseType = responseType
            self.scope = scope
            self.accessType = accessType
            self.prompt = prompt
            self.includeGrantedScopes = includeGrantedScopes
            self.state = state
        }
    }
}

extension Google.YouTube.Consent {
    public init(_ credential: Google.YouTube.Credential, redirect: IETF.RFC.`3986`.URI, state: String) {
        self.init(
            clientId: credential.id,
            redirectUri: redirect,
            responseType: "code",
            scope: Google.YouTube.scope,
            accessType: "offline",
            prompt: "consent",
            includeGrantedScopes: false,
            state: state
        )
    }

    public var address: IETF.RFC.`3986`.URI {
        get throws(Form.Error) {
            IETF.RFC.`3986`.URI(unchecked: "https://accounts.google.com/o/oauth2/v2/auth?" + (try Self.fields.text(self)))
        }
    }
}

extension Google.YouTube {
    public static var scope: String { "https://www.googleapis.com/auth/youtube.force-ssl" }
}
