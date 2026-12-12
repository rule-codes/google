// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "google",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Google", targets: ["Google"]),
        .library(name: "Google YouTube", targets: ["Google YouTube"]),
        .library(name: "Google YouTube HTTP Client", targets: ["Google YouTube HTTP Client"]),
        .library(name: "Google YouTube Test Support", targets: ["Google YouTube Test Support"]),
    ],
    traits: [
        .trait(name: "YouTube", description: "Google YouTube: YouTube's Data API as contracts with typed routes"),
        .trait(
            name: "HTTPClient",
            description: "Google YouTube HTTP Client: Google's origins over http-client",
            enabledTraits: ["YouTube"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/operation", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "Form", "JSON", "Either"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_3339", "IETF_RFC_3986", "IETF_RFC_5646"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3986"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax", "Map"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(name: "Google"),
        .target(
            name: "Google YouTube",
            dependencies: [
                .target(name: "Google"),
                .product(name: "Interface", package: "interface", condition: .when(traits: ["YouTube"])),
                .product(name: "Operation Walk", package: "operation", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP", package: "http-router", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP Router", package: "http-router", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP Router Form", package: "http-router", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP Router Interface", package: "http-router", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP Router JSON", package: "http-router", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP Router Reply", package: "http-router", condition: .when(traits: ["YouTube"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["YouTube"])),
                .product(name: "JSON Macros", package: "json", condition: .when(traits: ["YouTube"])),
                .product(name: "JSON IETF RFC 3339", package: "json", condition: .when(traits: ["YouTube"])),
                .product(name: "JSON IETF RFC 3986", package: "json", condition: .when(traits: ["YouTube"])),
                .product(name: "JSON IETF RFC 5646", package: "json", condition: .when(traits: ["YouTube"])),
                .product(name: "Form", package: "form", condition: .when(traits: ["YouTube"])),
                .product(name: "Form Macros", package: "form", condition: .when(traits: ["YouTube"])),
                .product(name: "Form IETF RFC 3986", package: "form", condition: .when(traits: ["YouTube"])),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["YouTube"])),
                .product(name: "Coder Macros", package: "coder", condition: .when(traits: ["YouTube"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["YouTube"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["YouTube"])),
            ]
        ),
        .target(
            name: "Google YouTube HTTP Client",
            dependencies: [
                .target(name: "Google YouTube"),
                .product(name: "HTTP", package: "http-router", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Google YouTube Test Support",
            dependencies: [
                .target(name: "Google YouTube")
            ]
        ),
        .testTarget(
            name: "Google YouTube Tests",
            dependencies: [
                .target(name: "Google YouTube"),
                .target(name: "Google YouTube HTTP Client"),
                .target(name: "Google YouTube Test Support"),
                .product(name: "Interface", package: "interface", condition: .when(traits: ["YouTube"])),
                .product(name: "Interface Test Support", package: "interface", condition: .when(traits: ["YouTube"])),
                .product(name: "Operation Walk", package: "operation", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP", package: "http-router", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP Router", package: "http-router", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP Router Interface", package: "http-router", condition: .when(traits: ["YouTube"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["YouTube"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["YouTube"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["YouTube"])),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
