// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "swift-garmin-personal-api",
    platforms: [
        .macOS(.v14),
        .iOS(.v17),
    ],
    products: [
        .library(name: "GarminPersonalAPI", targets: ["GarminPersonalAPI"]),
        .library(name: "GarminFIT", targets: ["GarminFIT"]),
        .executable(name: "garmin-personal", targets: ["garmin-personal"]),
    ],
    targets: [
        .target(name: "GarminPersonalAPI"),
        .target(name: "GarminFIT"),
        .executableTarget(
            name: "garmin-personal",
            dependencies: ["GarminPersonalAPI"]
        ),
        .testTarget(
            name: "GarminPersonalAPITests",
            dependencies: ["GarminPersonalAPI"],
            resources: [.copy("Fixtures")]
        ),
        .testTarget(
            name: "GarminFITTests",
            dependencies: ["GarminFIT"]
        ),
    ]
)
