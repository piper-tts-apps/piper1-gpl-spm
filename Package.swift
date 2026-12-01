// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "piper1-gpl",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_15)
    ],
    products: [
        .library(
            name: "piper1-gpl",
            targets: ["piper"])
    ],
    dependencies: [
        .package(url: "https://github.com/IhorShevchuk/espeak-ng-spm.git",
                 from: "2026.04.07")
    ],
    targets: [
        .target(name: "piper",
                dependencies: [
                    .product(name: "libespeak-ng", package: "espeak-ng-spm"),
                    .target(name: "onnxruntime")
                ],
                path: "",
                sources: [
                    "piper1-gpl/libpiper/src/piper.cpp",
                    "piper1-gpl/libpiper/src/chinese_phonemizer.cpp",
                ],
                publicHeadersPath: "piper-spm/public",
                cxxSettings: [
                    .headerSearchPath("piper-spm/headers"),
                    .headerSearchPath("piper1-gpl/libpiper/include")
                ]
               ),
        .target(name: "example-c",
                dependencies: [
                    .target(name: "piper")
                ],
                path: "examples/example-c",
                swiftSettings: [
                    .interoperabilityMode(.C),
                ]
        ),
        .target(name: "example-cpp",
                dependencies: [
                    .target(name: "piper")
                ],
                path: "examples/example-cpp",
                swiftSettings: [
                    .interoperabilityMode(.Cxx),
                ]
        ),
        .binaryTarget(name: "onnxruntime",
                            url: "https://github.com/piper-tts-apps/piper1-gpl-spm/releases/download/0.1.25/pod-archive-onnxruntime-c-1.22.0.zip",
                            // SHA256 checksum
                            checksum: "2b8d4a4202e5af34e8d952e135c42c8ad4379c36b8d466d24b27b432e32cba1c")
    ],
    cxxLanguageStandard: .cxx17
)
