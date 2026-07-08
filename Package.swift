// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "UnityRevenueAdManager",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "UnityRevenueAdManager",
            targets: ["UnityRevenueAdManagerWrapper", "UnityRevenueAdManagerCommonResources"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.0"),
    ],
    targets: [
        // ========== Wrapper Target（统一管理系统依赖）==========
        .target(
            name: "UnityRevenueAdManagerWrapper",
            dependencies: [
                .byName(name: "AppLovinAdapter"),
                .byName(name: "AppLovinMediationByteDanceAdapter"),
                .byName(name: "AppLovinMediationGoogleAdapter"),
                .byName(name: "AppLovinMediationGoogleAdManagerAdapter"),
                .byName(name: "AppLovinMediationIronSourceAdapter"),
                .byName(name: "AppLovinMediationUnityAdsAdapter"),
                .byName(name: "AppLovinMediationVungleAdapter"),
                .byName(name: "AppLovinSDK"),
                .byName(name: "DTExchangeAdapter"),
                .byName(name: "FBAudienceNetwork"),
                .byName(name: "GoogleMobileAds"),
                .byName(name: "IASDKCore"),
                .byName(name: "InMobiAdapter"),
                .byName(name: "InMobiSDK"),
                .byName(name: "IronSource"),
                .byName(name: "IronSourceAdapter"),
                .byName(name: "LiftoffMonetizeAdapter"),
                .byName(name: "MetaAdapter"),
                .byName(name: "MintegralAdapter"),
                .byName(name: "MTGSDK"),
                .byName(name: "MTGSDKBanner"),
                .byName(name: "MTGSDKBidding"),
                .byName(name: "MTGSDKInterstitialVideo"),
                .byName(name: "MTGSDKNativeAdvanced"),
                .byName(name: "MTGSDKNewInterstitial"),
                .byName(name: "MTGSDKReward"),
                .byName(name: "MTGSDKSplash"),
                .byName(name: "PAGAdSDK"),
                .byName(name: "UnityAdapter"),
                .byName(name: "UnityAds"),
                .byName(name: "UnityRevenueAdManager"),
                .byName(name: "UserMessagingPlatform"),
                .byName(name: "VungleAdsSDK"),
                .product(name: "UnityBridge", package: "UnityBridge"),
            ],
            path: "UnityRevenueAdManagerWrapper",
            linkerSettings: [
                // iOS 系统框架
                .linkedFramework("UIKit"),
                .linkedFramework("WebKit"),
                .linkedFramework("Network"),
                
                // 系统库
                .linkedLibrary("c++"),
            ]
        ),
        
        // ========== Binary Frameworks ==========
        .binaryTarget(
            name: "AppLovinAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/AppLovinAdapter.xcframework.zip",
            checksum: "e632933aa3861e4ea058e174972cd5368f0c2a6669f1d32ed703f298ef82e6fb"
        ),
        .binaryTarget(
            name: "AppLovinMediationByteDanceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/AppLovinMediationByteDanceAdapter.xcframework.zip",
            checksum: "c5381b9595f41e61e9798d4835f035968e9c5c3e767dce8cd674428bd20e40e2"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/AppLovinMediationGoogleAdapter.xcframework.zip",
            checksum: "c544c18447f1406fa0c5e8d74d99aa2f4c0dfb733c73596fd212454bd3fad0d5"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdManagerAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/AppLovinMediationGoogleAdManagerAdapter.xcframework.zip",
            checksum: "a9f1d211e9fd51e8ff09d0c07fbd3b52e0bbfe6a596e8a2290cd69b9897825ce"
        ),
        .binaryTarget(
            name: "AppLovinMediationIronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/AppLovinMediationIronSourceAdapter.xcframework.zip",
            checksum: "ca09cf37a0f4112aa8bdf305db43a4a3e5cc834b08e37a28eb5ee901dc783052"
        ),
        .binaryTarget(
            name: "AppLovinMediationUnityAdsAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/AppLovinMediationUnityAdsAdapter.xcframework.zip",
            checksum: "c325b96fa8227d3620f0b8208bdc81e93781341291233c34efdf2ed790464de0"
        ),
        .binaryTarget(
            name: "AppLovinMediationVungleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/AppLovinMediationVungleAdapter.xcframework.zip",
            checksum: "93c3a7cd75c4bab84895ad213b060ce5c825712cb287fda3c8affb006ab43554"
        ),
        .binaryTarget(
            name: "AppLovinSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/AppLovinSDK.xcframework.zip",
            checksum: "0c3d0929b7f844591fc280b21d8be50eacb5c6411f5fbaf07f498e83f7753c62"
        ),
        .binaryTarget(
            name: "DTExchangeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/DTExchangeAdapter.xcframework.zip",
            checksum: "3158f6e3105db5a9e25be64c66c2194de2a2de36c462c41c596db6b5687c630a"
        ),
        .binaryTarget(
            name: "FBAudienceNetwork",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/FBAudienceNetwork.xcframework.zip",
            checksum: "1140107771170989ee087214652975f5c8f2716603b7d656e4d7347f7a0e2bd8"
        ),
        .binaryTarget(
            name: "GoogleMobileAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/GoogleMobileAds.xcframework.zip",
            checksum: "a181ada2edc8bc941911a0f9a134c28d3492c125602ab74dab5cd404d94e3ec4"
        ),
        .binaryTarget(
            name: "IASDKCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/IASDKCore.xcframework.zip",
            checksum: "97d4e68ea561503640f2e9476665465a485db9274711fd42e018b88a2d50c247"
        ),
        .binaryTarget(
            name: "InMobiAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/InMobiAdapter.xcframework.zip",
            checksum: "9eee2d0e3d336a1f712bd64a6d9e5e08c9f708a9b7ca9b2b75ef7b73ce945b1c"
        ),
        .binaryTarget(
            name: "InMobiSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/InMobiSDK.xcframework.zip",
            checksum: "88c95e4dd2070328c56a327f211aee1a2ba1ad6559e2979240da96af0cae929e"
        ),
        .binaryTarget(
            name: "IronSource",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/IronSource.xcframework.zip",
            checksum: "faab3693f71199b5a5747386653fdd896b87b8052d3712a8c0c1eafa18ca252f"
        ),
        .binaryTarget(
            name: "IronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/IronSourceAdapter.xcframework.zip",
            checksum: "7dae09ce1cb54f012e3439e439d5d7f971633797d7803dccfcb49538407daa26"
        ),
        .binaryTarget(
            name: "LiftoffMonetizeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/LiftoffMonetizeAdapter.xcframework.zip",
            checksum: "d75c15202f9459341027499ca66e7428a952b9ead1f7385dd45e554939c59b39"
        ),
        .binaryTarget(
            name: "MetaAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MetaAdapter.xcframework.zip",
            checksum: "092094689e1dcf6bb4f287b0d4273687aa93d5537782b01b4b7fef9aa799b6b9"
        ),
        .binaryTarget(
            name: "MintegralAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MintegralAdapter.xcframework.zip",
            checksum: "40764cf03a448082ce0680fba6ecb167515d97331fe85243f31cc292f4d209a8"
        ),
        .binaryTarget(
            name: "MTGSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MTGSDK.xcframework.zip",
            checksum: "f8c0f01bc9934e27a1779cd7f9c3c659f9835bf9212e471b197ddc8ebdb4c4ca"
        ),
        .binaryTarget(
            name: "MTGSDKBanner",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MTGSDKBanner.xcframework.zip",
            checksum: "29086489ea9f1455ccee015fb44c22c541924940cfa668b9b07c14a44d3543c2"
        ),
        .binaryTarget(
            name: "MTGSDKBidding",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MTGSDKBidding.xcframework.zip",
            checksum: "62d8c438e5fb0931cb8354b090f5906c64bc990908444e2dbf5f15b97d37cdda"
        ),
        .binaryTarget(
            name: "MTGSDKInterstitialVideo",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MTGSDKInterstitialVideo.xcframework.zip",
            checksum: "49b47e39ead23c5186e89fb5bc19b2f94d951e77d7094aa6b9d52832b54180bc"
        ),
        .binaryTarget(
            name: "MTGSDKNativeAdvanced",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MTGSDKNativeAdvanced.xcframework.zip",
            checksum: "624793347f56a5496b66b357cc573dce236bf24ce921c22269c46df8d194c0b3"
        ),
        .binaryTarget(
            name: "MTGSDKNewInterstitial",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MTGSDKNewInterstitial.xcframework.zip",
            checksum: "d35fb77537a7bfb8c287b914b5c140b24e0bc136537a7515dfefca5390b9ab5d"
        ),
        .binaryTarget(
            name: "MTGSDKReward",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MTGSDKReward.xcframework.zip",
            checksum: "712583c486c394a407f6c7bb96752a7944f75d4ab56ab7da058a43216a0cd7bf"
        ),
        .binaryTarget(
            name: "MTGSDKSplash",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/MTGSDKSplash.xcframework.zip",
            checksum: "b538e76c1103ea2d5c7ba159eb332128a0f4ec4faa3ba762b4644936660c8a61"
        ),
        .binaryTarget(
            name: "PAGAdSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/PAGAdSDK.xcframework.zip",
            checksum: "1a8558b56b1a8e62d3f6be6efa20631b9a95fa1292b2adccf247919d153a0236"
        ),
        .binaryTarget(
            name: "UnityAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/UnityAdapter.xcframework.zip",
            checksum: "9b874f82ae53a45df783884177e7a158599403168119f0896c2506f3dde74f7b"
        ),
        .binaryTarget(
            name: "UnityAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/UnityAds.xcframework.zip",
            checksum: "885a739662a1d62a9e5b3d0b972a315dcb1bff65d91b982532be39313237be23"
        ),
        .binaryTarget(
            name: "UnityRevenueAdManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/UnityRevenueAdManager.xcframework.zip",
            checksum: "53972bd67a3506fe6221daf360a5b59220c9a4268b5ff236a26b1cb371d0448c"
        ),
        .binaryTarget(
            name: "UserMessagingPlatform",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/UserMessagingPlatform.xcframework.zip",
            checksum: "d67f2413cc1e7a6bbc28c76dfb1195e1c4d1b09b7a074b20037d733b13a2a681"
        ),
        .binaryTarget(
            name: "VungleAdsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2-dev-1481116/VungleAdsSDK.xcframework.zip",
            checksum: "59e5669991ea26bab639fcb60115a4e4b6da9a517a16fe446a9a1d642ff3f30a"
        ),
        
        // ========== Bundle Resources ==========
        .target(
            name: "UnityRevenueAdManagerCommonResources",
            dependencies: [],
            path: "UnityRevenueAdManagerCommonResources",
            exclude: ["Resources"],
            sources: ["Placeholder.swift"],
            resources: [.copy("Resources")],
            publicHeadersPath: nil
        )
    ]
)
