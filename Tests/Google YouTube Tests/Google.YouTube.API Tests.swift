#if YouTube
    import Byte
    import Cardinal
    import Google_YouTube
    import Google_YouTube_Test_Support
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Interface
    import Interface_Test_Support
    import Operation_Walk
    import Testing

    extension Google.YouTube.API {
        @Suite
        struct Test {
            @Suite
            struct Unit {}

            @Suite
            struct Integration {}
        }
    }

    extension Google.YouTube.API.Test {
        static var access: IETF.RFC.`6750`.Bearer {
            get throws(IETF.RFC.`6750`.Bearer.Error) {
                try IETF.RFC.`6750`.Bearer(token: Google.YouTube.Holding.access)
            }
        }

        static let video: Google.YouTube.Video.ID = "video-1"

        static func holding() -> Google.YouTube.Holding {
            Google.YouTube.Holding(videos: [.invented(1)], threads: ([1, 2, 3, 4, 5] as [Cardinal]).map { .invented($0, on: video) })
        }
    }

    extension Google.YouTube.API.Test.Unit {
        typealias Test = Google.YouTube.API.Test

        @Test
        func `a token is asked for with the grant as a form`() throws {
            let call = Google.YouTube.API.Call.tokens(.create(.refresh("kept", credential: .invented)))
            let request = try Google.YouTube.API.router.request(for: call)

            #expect(request.method == .post)
            #expect(request.target.reference == "/token")
            #expect(text(request.content) == "grant_type=refresh_token&refresh_token=kept&client_id=client-invented&client_secret=secret-invented")
            #expect(try Google.YouTube.API.Laws.reads(call))
        }

        @Test
        func `a code is exchanged with the address it was sent back to`() throws {
            let back = IETF.RFC.`3986`.URI(unchecked: "https://site.example/back")
            let call = Google.YouTube.API.Call.tokens(.create(.code("c 1", redirect: back, credential: .invented)))
            let request = try Google.YouTube.API.router.request(for: call)

            #expect(
                text(request.content)
                    == "grant_type=authorization_code&code=c+1&redirect_uri=https%3A%2F%2Fsite.example%2Fback"
                    + "&client_id=client-invented&client_secret=secret-invented"
            )
            #expect(try Google.YouTube.API.Laws.reads(call))
        }

        @Test
        func `the account's channel is asked with the bearer`() throws {
            let call = try Google.YouTube.API.Call.channels(.mine(access: Test.access))
            let request = try Google.YouTube.API.router.request(for: call)

            #expect(request.method == .get)
            #expect(request.target.reference == "/youtube/v3/channels?part=snippet&mine=true")
            #expect(request.headers[.authorization].first?.text == "Bearer access-invented")
            #expect(try Google.YouTube.API.Laws.reads(call))
        }

        @Test
        func `a video is asked by its id for its status`() throws {
            let call = try Google.YouTube.API.Call.videos(.retrieve(id: "abc", access: Test.access))
            let request = try Google.YouTube.API.router.request(for: call)

            #expect(request.target.reference == "/youtube/v3/videos?part=status&id=abc")
            #expect(try Google.YouTube.API.Laws.reads(call))
        }

        @Test
        func `making a video public puts its status`() throws {
            let call = try Google.YouTube.API.Call.videos(.update(.public("abc"), access: Test.access))
            let request = try Google.YouTube.API.router.request(for: call)

            #expect(request.method == .put)
            #expect(request.target.reference == "/youtube/v3/videos?part=status")
            #expect(text(request.content) == #"{"id":"abc","status":{"privacyStatus":"public","selfDeclaredMadeForKids":false,"embeddable":true}}"#)
            #expect(try Google.YouTube.API.Laws.reads(call))
        }

        @Test
        func `an upload starts private with its size and type`() throws {
            let call = try Google.YouTube.API.Call.uploads(.start(.init(title: "T", description: "D"), size: 5, type: "video/mp4", access: Test.access))
            let request = try Google.YouTube.API.router.request(for: call)

            #expect(request.method == .post)
            #expect(request.target.reference == "/upload/youtube/v3/videos?uploadType=resumable&part=snippet,status")
            #expect(
                text(request.content)
                    == #"{"snippet":{"title":"T","description":"D","categoryId":"27"},"#
                    + #""status":{"privacyStatus":"private","selfDeclaredMadeForKids":false,"embeddable":true}}"#
            )
            #expect(request.headers[Google.YouTube.Upload.length].first?.text == "5")
            #expect(request.headers[Google.YouTube.Upload.type].first?.text == "video/mp4")
            #expect(request.headers[.authorization].first?.text == "Bearer access-invented")
            #expect(try Google.YouTube.API.Laws.reads(call))
        }

        @Test
        func `a part is put at the upload's address with its range`() throws {
            let upload = Google.YouTube.Upload(address: IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com/upload/youtube/v3/videos?upload_id=7"))
            let call = Google.YouTube.API.Call.uploads(.send(upload, range: .init(3, count: 2, of: 5), bytes: bytes(2)))
            let request = try Google.YouTube.API.router.request(for: call)

            #expect(request.method == .put)
            #expect(request.target.reference == "https://www.googleapis.com/upload/youtube/v3/videos?upload_id=7")
            #expect(request.headers[Google.YouTube.Upload.Range.field].first?.text == "bytes 3-4/5")
            #expect(request.content == bytes(2))
            #expect(try Google.YouTube.API.Laws.reads(call))
            #expect(try Google.YouTube.API.Laws.reads(.uploads(.send(upload, range: .status(size: 5), bytes: []))))
        }

        @Test
        func `a page of comments names the video, the key and the page`() throws {
            let call = Google.YouTube.API.Call.comments(.list(.init(videoId: "abc", maxResults: 100, pageToken: "more", key: "k")))
            let request = try Google.YouTube.API.router.request(for: call)

            #expect(
                request.target.reference
                    == "/youtube/v3/commentThreads?part=snippet,replies&order=relevance&textFormat=plainText"
                    + "&videoId=abc&maxResults=100&pageToken=more&key=k"
            )
            #expect(try Google.YouTube.API.Laws.reads(call))
        }

        @Test
        func `a call's address resolves its reference against the origin that serves it`() throws {
            let comments = Google.YouTube.API.Call.comments(.list(.init(videoId: "abc", key: "k")))
            let token = Google.YouTube.API.Call.tokens(.create(.refresh("kept", credential: .invented)))

            #expect(
                try Google.YouTube.API.address(of: comments).value
                    == "https://www.googleapis.com/youtube/v3/commentThreads?part=snippet,replies&order=relevance"
                    + "&textFormat=plainText&videoId=abc&key=k"
            )
            #expect(try Google.YouTube.API.address(of: token).value == "https://oauth2.googleapis.com/token")
        }

        @Test
        func `the consent address asks for a refresh token and carries the state`() throws {
            let consent = Google.YouTube.Consent(.invented, redirect: IETF.RFC.`3986`.URI(unchecked: "https://site.example/back"), state: "s 1")

            #expect(
                try consent.address.value
                    == "https://accounts.google.com/o/oauth2/v2/auth?client_id=client-invented"
                    + "&redirect_uri=https%3A%2F%2Fsite.example%2Fback&response_type=code"
                    + "&scope=https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fyoutube.force-ssl"
                    + "&access_type=offline&prompt=consent&include_granted_scopes=false&state=s+1"
            )
        }

        @Test
        func `a refusal reads either of Google's errors`() throws {
            let oauth = HTTP.Router.Response(
                status: .badRequest,
                headers: [],
                content: Array(#"{"error":"invalid_grant","error_description":"Token has been expired or revoked."}"#.utf8).map(Byte.init(bitPattern:))
            )
            let data = HTTP.Router.Response(
                status: .forbidden,
                headers: [],
                content: Array(#"{"error":{"code":403,"message":"Quota.","errors":[{"reason":"quotaExceeded"}]}}"#.utf8).map(Byte.init(bitPattern:))
            )
            var first = oauth
            var second = data

            #expect(try Google.YouTube.Failure.refusal.parse(&first) == .refused(.init(reason: "invalid_grant", message: "Token has been expired or revoked."), .badRequest))
            #expect(try Google.YouTube.Failure.refusal.parse(&second) == .refused(.init(reason: "quotaExceeded", message: "Quota."), .forbidden))
        }

        @Test(arguments: [
            ("https://www.youtube.com/watch?v=abc&t=3", "abc"),
            ("https://youtu.be/abc?si=x", "abc"),
            ("https://www.youtube.com/shorts/abc", "abc"),
            ("https://www.youtube.com/live/abc", "abc"),
        ])
        func `a video's id is found in each form of its address`(address: String, id: String) throws {
            #expect(Google.YouTube.Video.id(in: try IETF.RFC.`3986`.URI(address)) == Google.YouTube.Video.ID(id))
        }

        @Test
        func `another site has no video`() throws {
            #expect(Google.YouTube.Video.id(in: try IETF.RFC.`3986`.URI("https://example.com/watch?v=abc")) == nil)
        }

        @Test
        func `a thread gives its comment and replies, and which the channel wrote`() {
            let thread = Google.YouTube.Comment.Thread.invented(1, on: "abc")

            #expect(thread.comments.map(\.id) == ["thread-1", "thread-1.reply"])
            #expect(thread.comments.map(thread.channel(of:)) == [.other, .owner])
        }
    }

    extension Google.YouTube.API.Test.Integration {
        typealias Test = Google.YouTube.API.Test

        @Test
        func `the root built over the served fake answers each call as the implementation does`() async throws {
            let held = Test.holding()
            let youtube = Google.YouTube.API(sending: Google.YouTube.API.served(.holding(held)))

            let token = try await youtube.tokens.create(.refresh(held.refresh, credential: .invented))
            let access = try #require(token.bearer)
            #expect(try await youtube.channels.mine(access: access).items == [.invented])
            #expect(try await youtube.videos.retrieve(id: Test.video, access: access).items == [.invented(1)])
            #expect(try await youtube.videos.update(.public(Test.video), access: access).status?.privacy == .public)
            await #expect(throws: Google.YouTube.Failure.refused(.init(reason: "invalid_grant", message: "Token has been expired or revoked."), .badRequest)) {
                try await youtube.tokens.create(.refresh("gone", credential: .invented))
            }
            await #expect(throws: Google.YouTube.Failure.refused(.init(reason: "videoNotFound", message: "The video was not found."), .notFound)) {
                try await youtube.videos.update(.public("gone"), access: access)
            }
        }

        @Test
        func `an upload goes in parts and ends with the video`() async throws {
            let held = Test.holding()
            let youtube = Google.YouTube.API(sending: Google.YouTube.API.served(.holding(held)))

            let upload = try await youtube.uploads.start(.init(title: "T", description: "D"), size: 5, type: "video/mp4", access: Test.access)
            #expect(try await youtube.uploads.send(upload, range: .status(size: 5), bytes: []) == .received(0))
            #expect(try await youtube.uploads.send(upload, range: .init(0, count: 3, of: 5), bytes: bytes(3)) == .received(3))
            #expect(try await youtube.uploads.send(upload, range: .status(size: 5), bytes: []) == .received(3))
            let done = try await youtube.uploads.send(upload, range: .init(3, count: 2, of: 5), bytes: bytes(2, from: 3))
            guard case .done(let video) = done else {
                Issue.record("the last part gave \(done)")
                return
            }
            #expect(video.status?.privacy == .private)
            #expect(video.address.value == "https://youtu.be/\(video.id)")
        }

        @Test
        func `a call sent through the answer equals the implementation called directly`() async throws {
            let youtube = Google.YouTube.API.holding(Test.holding())
            let videos = Interface.Path<Google.YouTube.API, Google.YouTube.API>.root.appending(Google.YouTube.API.Structure.videos.self)
            let comments = Interface.Path<Google.YouTube.API, Google.YouTube.API>.root.appending(Google.YouTube.API.Structure.comments.self)

            #expect(try await Google.YouTube.API.Laws.answers(Google.YouTube.Videos.Retrieve.self, .init(id: Test.video, access: Test.access), at: videos, as: youtube))
            #expect(try await Google.YouTube.API.Laws.answers(Google.YouTube.Videos.Update.self, .init(.public("gone"), access: Test.access), at: videos, as: youtube))
            #expect(await Google.YouTube.API.Laws.answers(Google.YouTube.Comments.List.self, .init(.init(videoId: Test.video, maxResults: 2, key: "key-invented")), at: comments, as: youtube))
        }

        @Test
        func `the walk over the pages of comments reads every thread`() async throws {
            let youtube = Google.YouTube.API(sending: Google.YouTube.API.served(.holding(Test.holding())))
            let limit = try #require(Operation.Walk.Limit(pages: 10, items: 100))
            let threads = try await Google.YouTube.Comments.List.walk(
                on: youtube.comments,
                from: .init(videoId: Test.video, maxResults: 2, key: "key-invented"),
                limit: limit
            )

            #expect(threads == ([1, 2, 3, 4, 5] as [Cardinal]).map { Google.YouTube.Comment.Thread.invented($0, on: Test.video) })
        }

        @Test
        func `the recording double of the root records each call as the root's call`() async throws {
            let recording = Interface.Recording<Google.YouTube.API.Call>()
            let youtube = Google.YouTube.API(answering: Interface.Recorded(Google.YouTube.API.holding(Test.holding()), in: recording))

            _ = try await youtube.videos.retrieve(id: Test.video, access: Test.access)

            #expect(try recording.calls == [.videos(.retrieve(id: Test.video, access: Test.access))])
        }
    }
#endif
