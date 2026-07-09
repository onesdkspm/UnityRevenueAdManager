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
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.3"),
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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/AppLovinAdapter.xcframework.zip",
            checksum: "22aa99793a313c4e59a1f2fb617421c8ad582ca4d900be715cca8cd7e38c6b9b"
        ),
        .binaryTarget(
            name: "AppLovinMediationByteDanceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/AppLovinMediationByteDanceAdapter.xcframework.zip",
            checksum: "09063b9579b021099b7bf1cddc9a443649bb0b977e6b76b649993e9840a709d7"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/AppLovinMediationGoogleAdapter.xcframework.zip",
            checksum: "3e55979d1860bd849b481593cf3e79ce2f28111730bafb94472a2e20416b841f"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdManagerAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/AppLovinMediationGoogleAdManagerAdapter.xcframework.zip",
            checksum: "1ae2ed8a6479ab484be17a375dbe6e5f9dbcff8e4e121e8eb5f0868b40bdb267"
        ),
        .binaryTarget(
            name: "AppLovinMediationIronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/AppLovinMediationIronSourceAdapter.xcframework.zip",
            checksum: "8f9cd6b19903afe4f8bc43b067b8e9cdd647aa22646ac9531d0cf7bc6a4505b2"
        ),
        .binaryTarget(
            name: "AppLovinMediationUnityAdsAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/AppLovinMediationUnityAdsAdapter.xcframework.zip",
            checksum: "04a36766e53d65d6210b102afe61d4df5b87569aedca0091c61da08b333e745f"
        ),
        .binaryTarget(
            name: "AppLovinMediationVungleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/AppLovinMediationVungleAdapter.xcframework.zip",
            checksum: "e2da15dab3f866fa8e1f3569fbb0c0919ee79907902d51ea2ed9ef8e8995aef8"
        ),
        .binaryTarget(
            name: "AppLovinSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/AppLovinSDK.xcframework.zip",
            checksum: "88a99810b4ec537f414e90e4926820e817bd836cff09e9374ba847118f8e18cf"
        ),
        .binaryTarget(
            name: "DTExchangeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/DTExchangeAdapter.xcframework.zip",
            checksum: "9e6c772bbc23f6e2c380c56193e957d95183f43305515f7ff2867fc693aea4e9"
        ),
        .binaryTarget(
            name: "FBAudienceNetwork",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/FBAudienceNetwork.xcframework.zip",
            checksum: "0f6792d02a85fc5d87be2e57ba9ae92e4790d1b7ee0b3266bfe31c7ced082f94"
        ),
        .binaryTarget(
            name: "GoogleMobileAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/GoogleMobileAds.xcframework.zip",
            checksum: "1e2953bf83ba4b10e0e3eb4f703ae4563b58aae7d8f1efeb2e1323c5fb5d53b2"
        ),
        .binaryTarget(
            name: "IASDKCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/IASDKCore.xcframework.zip",
            checksum: "63f7d37964ba931bda16c7db1f1690cb13df472f900e24c4e4b8ce2a90677d4a"
        ),
        .binaryTarget(
            name: "InMobiAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/InMobiAdapter.xcframework.zip",
            checksum: "902b91a4d42b91daaebde10d3790da9cbc1d20cb2aac251ff443e0e260cf75ff"
        ),
        .binaryTarget(
            name: "InMobiSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/InMobiSDK.xcframework.zip",
            checksum: "bf7885d323818130e04d4e887d7e211a7e3f81ed2c6f816fc374fcb75b7c4bf0"
        ),
        .binaryTarget(
            name: "IronSource",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/IronSource.xcframework.zip",
            checksum: "9976e1d1ff262d99cc486749d7911628eddd870921a092f32c1bb3e7a0a205a0"
        ),
        .binaryTarget(
            name: "IronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/IronSourceAdapter.xcframework.zip",
            checksum: "1d0f9b92032a481970f5485ec51d595097fb66f670016fd2af8c3a3c1be20d74"
        ),
        .binaryTarget(
            name: "LiftoffMonetizeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/LiftoffMonetizeAdapter.xcframework.zip",
            checksum: "9751707a3f2dbab1743c00e075429b83d75364c2b45cc1fb21ac9d35a659e6b6"
        ),
        .binaryTarget(
            name: "MetaAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MetaAdapter.xcframework.zip",
            checksum: "f27500e04c4599a6165a687ca3e189e89ab13565d4860116629a32b3a3530d44"
        ),
        .binaryTarget(
            name: "MintegralAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MintegralAdapter.xcframework.zip",
            checksum: "8189a07bb0383dad578cf8061c8a65e41f2ba93a319ee7ea38d08c127dbd63b7"
        ),
        .binaryTarget(
            name: "MTGSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MTGSDK.xcframework.zip",
            checksum: "1b0e607917cc8cc129dcd3433020b280ffc77b50f125df2aa7eb78fa3b080da4"
        ),
        .binaryTarget(
            name: "MTGSDKBanner",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MTGSDKBanner.xcframework.zip",
            checksum: "665e76ff90b71d5a888c5c08657767a718fa6dfa62004bdbbbdd0b529a5132cb"
        ),
        .binaryTarget(
            name: "MTGSDKBidding",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MTGSDKBidding.xcframework.zip",
            checksum: "33604457f00021a323c225d1e6d968cf024b55eae2f2fbba58eec97994811e61"
        ),
        .binaryTarget(
            name: "MTGSDKInterstitialVideo",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MTGSDKInterstitialVideo.xcframework.zip",
            checksum: "e0809e58200714bad5232fec31823050e28c9a5ca89c3d09d726845578003491"
        ),
        .binaryTarget(
            name: "MTGSDKNativeAdvanced",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MTGSDKNativeAdvanced.xcframework.zip",
            checksum: "8012f8007a50ebb7c5840cffc0036b6927c9ae317f0e34ba8a0d177849b29e64"
        ),
        .binaryTarget(
            name: "MTGSDKNewInterstitial",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MTGSDKNewInterstitial.xcframework.zip",
            checksum: "90c6579021b00921929e81fab7dc0a6a25be35a8b9399f5c5ab14a5d408ab167"
        ),
        .binaryTarget(
            name: "MTGSDKReward",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MTGSDKReward.xcframework.zip",
            checksum: "e737de4302792f939b7189c53c4492beffc7561d37da899733bb6ac8e6f641c9"
        ),
        .binaryTarget(
            name: "MTGSDKSplash",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/MTGSDKSplash.xcframework.zip",
            checksum: "65f6b9793201bb4ae28dba0739712dbc00deafcf5d6055cc4998b1c68b63c6d1"
        ),
        .binaryTarget(
            name: "PAGAdSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/PAGAdSDK.xcframework.zip",
            checksum: "72f7dd7c5ee5b56b836144b679089ec6f27801a76024ea85ce4f65ac677b3f83"
        ),
        .binaryTarget(
            name: "UnityAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/UnityAdapter.xcframework.zip",
            checksum: "c090e60fef79980d545672548ac75c68c7837ef7f0d98e03d39114a724b83e5a"
        ),
        .binaryTarget(
            name: "UnityAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/UnityAds.xcframework.zip",
            checksum: "c1d4bb147afd50bf3a06863dd35de1f0c9036b09011e30412769b8b28922de39"
        ),
        .binaryTarget(
            name: "UnityRevenueAdManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/UnityRevenueAdManager.xcframework.zip",
            checksum: "a8a75ed185e804fd2cdbb3889bde4eb467bfb37027f593161552de11ec7c1543"
        ),
        .binaryTarget(
            name: "UserMessagingPlatform",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/UserMessagingPlatform.xcframework.zip",
            checksum: "0a3ba06d45c8664a31d7e390ad61ac366dc4674aa3186d0eaff7cf2ae6d8c6c6"
        ),
        .binaryTarget(
            name: "VungleAdsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1482641/VungleAdsSDK.xcframework.zip",
            checksum: "709b326bb7f795a3ce26db5d4d7f3efe7d919eabfbaeb85a99c83ad7aa70111b"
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
