// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "TreeSitterLess",
    products: [
        .library(name: "TreeSitterLess", targets: ["TreeSitterLess"]),
    ],
    dependencies: [
        .package(name: "SwiftTreeSitter", url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.9.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterLess",
            dependencies: [],
            path: ".",
            sources: [
                "src/parser.c",
                "src/scanner.c",
            ],
            resources: [
                .copy("queries"),
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")],
        ),
        .testTarget(
            name: "TreeSitterLessTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterLess",
            ],
            path: "bindings/swift/TreeSitterLessTests",
        ),
    ],
    cLanguageStandard: .c11,
)
