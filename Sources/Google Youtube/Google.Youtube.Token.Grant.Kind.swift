#if Youtube
    public import Form

    extension Google.Youtube.Token.Grant {
        @frozen public enum Kind: String, Sendable, Hashable {
            case code = "authorization_code"
            case refresh = "refresh_token"
        }
    }

    extension Google.Youtube.Token.Grant.Kind: Form.Coded {}
#endif
