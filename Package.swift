// swift-tools-version:5.7

import PackageDescription

let package = Package(
    name: "Mixpanel",
    platforms: [
      .iOS(.v15),
      .tvOS(.v15),
      .macOS(.v12),
      .watchOS(.v9),
    ],
    products: [
        .library(name: "Mixpanel", targets: ["Mixpanel"]),
    ],
    targets: [
        .target(
            name: "Mixpanel",
            path: "Sources",
            resources: [
                .copy("Mixpanel/PrivacyInfo.xcprivacy")
            ],
            cSettings: [
                .headerSearchPath("."),
            ]
        ),
    ]
)
