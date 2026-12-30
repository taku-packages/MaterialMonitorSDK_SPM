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
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/Material_monitor/nochina/1.0.3/MaterialMonitorSDK-1.0.3.zip",
            checksum: "9e41fbb2bec8ce1a60b656025762f58e0395a039d7ee8cd87673278c15e833ff"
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
                .linkedFramework("WebKit"),
                .linkedFramework("Network"),
                .linkedFramework("CoreTelephony"),
                .linkedLibrary("c++")
            ]
        )
    ]
)
