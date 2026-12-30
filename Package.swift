// swift-tools-version: 6.0
import PackageDescription

// Used only by apps on React Native's SwiftPM setup (`react-native spm`, the default for new
// apps since 0.89). CocoaPods apps use the podspec. React Native links this package to
// build/generated/autolinking/libs/KrdpassAuthReactNative in the app and resolves the two
// relative paths from there.
let package = Package(
    name: "KrdpassAuthReactNative",
    platforms: [.iOS("15.1")],
    products: [
        .library(name: "KrdpassAuthReactNative", targets: ["KrdpassAuthReactNative"])
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
        // The same native core the podspec pins. Exact, so an app cannot drift onto another one.
        .package(url: "https://github.com/ditkrg/krdpass-auth-sdk-ios.git", exact: "1.6.1"),
    ],
    targets: [
        // SwiftPM compiles one language per target. The Objective-C++ facade declares the Swift
        // class by hand, so the dependency runs one way only.
        .target(
            name: "KrdpassAuthReactNativeSwift",
            dependencies: [
                .product(name: "KrdpassAuth", package: "krdpass-auth-sdk-ios"),
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
            ],
            path: "ios",
            exclude: ["KrdpassAuthReactNativeModule.h", "KrdpassAuthReactNativeModule.mm"],
            sources: ["KrdpassAuthReactNativeModule.swift"]
        ),
        .target(
            name: "KrdpassAuthReactNative",
            dependencies: [
                "KrdpassAuthReactNativeSwift",
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
            ],
            path: "ios",
            exclude: ["KrdpassAuthReactNativeModule.swift"],
            sources: ["KrdpassAuthReactNativeModule.mm"],
            publicHeadersPath: ".",
            cxxSettings: [
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ]
        ),
    ],
    cxxLanguageStandard: .cxx20
)
