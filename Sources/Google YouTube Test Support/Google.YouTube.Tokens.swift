#if YouTube
    public import Google_YouTube

    extension Google.YouTube.Tokens {
        public static func holding(_ held: Google.YouTube.Holding) -> Self {
            Self(create: { input throws(Google.YouTube.Failure) in
                let grant = input.grant
                guard grant.client == Google.YouTube.Credential.invented.id, grant.secret == Google.YouTube.Credential.invented.secret else {
                    throw .refused(Google.YouTube.Error(reason: "invalid_client", message: "Unauthorized"), .unauthorized)
                }
                switch grant.kind {
                case .code where grant.code == "code-invented":
                    return Google.YouTube.Token(access: Google.YouTube.Holding.access, refresh: held.refresh, expiry: 3599)

                case .refresh where grant.refreshToken == held.refresh:
                    return Google.YouTube.Token(access: Google.YouTube.Holding.access, expiry: 3599)

                default:
                    throw .refused(Google.YouTube.Error(reason: "invalid_grant", message: "Token has been expired or revoked."), .badRequest)
                }
            })
        }
    }
#endif
