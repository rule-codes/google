#if YouTube
    public import Form

    extension Google.YouTube.Token.Grant {
        @frozen public enum Kind: String, Sendable, Hashable {
            case code = "authorization_code"
            case refresh = "refresh_token"
        }
    }

    extension Google.YouTube.Token.Grant.Kind: Form.Coded {}
#endif
