// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "libdatachannel",
    platforms: [.iOS(.v13), .tvOS(.v13), .macOS(.v11), .macCatalyst(.v14), .visionOS("1.3")],
    products: [.library(name: "libdatachannel", targets: ["RTC"])],
    dependencies: [.package(url: "https://github.com/krzyzanowskim/OpenSSL-Package.git", "3.3.3001"..<"4.0.0")],
    targets: [
        .binaryTarget(name: "libdatachannel", url: "https://github.com/HaishinKit/libdatachannel-xcframework/releases/download/v0.24.9/libdatachannel.xcframework.zip", checksum: "18727f44a50ae05c58888d969296c6b4aa6060274ea89a6b2321a9650864dadd"),
        .target(name: "RTC", dependencies: ["libdatachannel", .product(name: "OpenSSL", package: "OpenSSL-Package")],
                linkerSettings: [.linkedLibrary("c++")])
    ]
)
