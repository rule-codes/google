#if Youtube
    public import Google_Youtube

    extension Google.Youtube.API {
        @frozen
        public enum Laws {}
    }

    extension Google.Youtube.API.Laws {
        public static func reads(_ call: Google.Youtube.API.Call) throws(HTTP.Router.Error) -> Bool {
            try HTTP.Law.reads(call, with: Google.Youtube.API.router)
        }

        public static func answers<Head: HTTP.Answered>(
            _ operation: Head.Type,
            _ input: Head.Input,
            at path: Interface.Path<Google.Youtube.API, Head.Owner>,
            as implementation: Google.Youtube.API
        ) async -> Bool
        where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
            await HTTP.Law.answers(operation, input, at: path, as: implementation)
        }
    }
#endif
