// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "Quench",
    platforms: [
        .macOS("14.2")
    ],
    products: [
        .executable(name: "Quench", targets: ["Quench"]),
        .executable(name: "QuenchWatchdog", targets: ["QuenchWatchdog"]),
        .executable(
            name: "QuenchPrivilegedHelper",
            targets: ["QuenchPrivilegedHelper"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/sparkle-project/Sparkle",
            exact: "2.9.5"
        )
    ],
    targets: [
        .target(
            name: "QuenchSafety",
            linkerSettings: [
                .linkedFramework("Security")
            ]
        ),
        .target(
            name: "QuenchSensors",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("IOKit")
            ]
        ),
        .executableTarget(
            name: "Quench",
            dependencies: [
                "QuenchSafety",
                "QuenchSensors",
                .product(name: "Sparkle", package: "Sparkle")
            ],
            linkerSettings: [
                .linkedFramework("AppKit"),
                .linkedFramework("CoreAudio"),
                .linkedFramework("IOKit"),
                .linkedFramework("ServiceManagement"),
                .unsafeFlags([
                    "-Xlinker", "-rpath",
                    "-Xlinker", "@executable_path/../Frameworks"
                ])
            ]
        ),
        .executableTarget(
            name: "QuenchWatchdog",
            dependencies: ["QuenchSafety"]
        ),
        .executableTarget(
            name: "QuenchPrivilegedHelper",
            dependencies: ["QuenchSafety"]
        ),
        .testTarget(
            name: "QuenchTests",
            dependencies: [
                "Quench",
                "QuenchSafety",
                "QuenchWatchdog",
                "QuenchPrivilegedHelper",
                .product(name: "Sparkle", package: "Sparkle")
            ],
            linkerSettings: [
                .unsafeFlags([
                    "-Xlinker", "-rpath",
                    "-Xlinker", "@loader_path/../../.."
                ])
            ]
        )
    ],
    cLanguageStandard: .c2x
)
