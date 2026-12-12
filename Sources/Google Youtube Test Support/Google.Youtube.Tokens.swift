#if Youtube
    public import Google_Youtube

    extension Google.Youtube.Tokens {
        public static func holding(_ held: Google.Youtube.Holding) -> Self {
            Self(create: { input throws(Google.Youtube.Failure) in
                let grant = input.grant
                guard grant.client == Google.Youtube.Credential.invented.id, grant.secret == Google.Youtube.Credential.invented.secret else {
                    throw .refused(Google.Youtube.Error(reason: "invalid_client", message: "Unauthorized"), .unauthorized)
                }
                switch grant.kind {
                case .code where grant.code == "code-invented":
                    return Google.Youtube.Token(access: Google.Youtube.Holding.access, refresh: held.refresh, expiry: 3599)

                case .refresh where grant.refreshToken == held.refresh:
                    return Google.Youtube.Token(access: Google.Youtube.Holding.access, expiry: 3599)

                default:
                    throw .refused(Google.Youtube.Error(reason: "invalid_grant", message: "Token has been expired or revoked."), .badRequest)
                }
            })
        }
    }
#endif
