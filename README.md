# google

Shared root namespace for Google documents. It declares `Google` and nothing else; a package named `google-x` extends it with `Google.X`.

## Laws

- `Google` is an uninhabited namespace. A package named `google-x` declares `Google.X` beneath it and depends on this package.
