public import Google_YouTube
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import Interface

extension Google.YouTube.API {
    @frozen
    public enum Laws {}
}

extension Google.YouTube.API.Laws {
    public static func reads(_ call: Google.YouTube.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.YouTube.API.router)
    }

    public static func answers<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        at path: Interface.Path<Google.YouTube.API, Head.Owner>,
        as implementation: Google.YouTube.API
    ) async -> Bool
    where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await HTTP.Law.answers(operation, input, at: path, as: implementation)
    }
}
