// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "MaterialMonitorSDK",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "MaterialMonitorSDK",
            targets: ["MaterialMonitorSDKTarget"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "MaterialMonitorSDK",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/Material_monitor/nochina/1.0.4/MaterialMonitorSDK-1.0.4.zip",
            checksum: "0c2c3ab2be2dd189bcbafa46b8ceb4d048c772ebda4dd3533b235e97c21cff8b"
        ),
        .target(
            name: "MaterialMonitorSDKTarget",
            dependencies: [
                "MaterialMonitorSDK"
            ],
            path: "Sources/MaterialMonitorSDKTarget",
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreImage"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("StoreKit"),
                .linkedFramework("Network"),
                .linkedFramework("CoreTelephony"),
                .linkedLibrary("c++")
            ]
        )
    ]
)
