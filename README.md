# google

Use this package when a package of a document or an API that Google issues needs the root namespace `Google`. The product `Google` declares `Google` and nothing else. Each of Google's publications is its own package beneath it, named `google-y` with its types under `Google.Y`: YouTube's Data API is google-youtube, with `Google.YouTube`.

## Laws

- `Google` is an uninhabited namespace. A package of a Google publication declares `Google.Y` beneath it and depends on the product `Google` alone.
