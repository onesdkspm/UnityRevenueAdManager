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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/AppLovinAdapter.xcframework.zip",
            checksum: "e93c6f96080ed093fbb4fd541844102a7abe6441e3e206de71ebf9031b94cc11"
        ),
        .binaryTarget(
            name: "AppLovinMediationByteDanceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/AppLovinMediationByteDanceAdapter.xcframework.zip",
            checksum: "ca52358ba467964021cf52d0eac5fc64a2f0f4efa59b5612082bfe27865f0349"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/AppLovinMediationGoogleAdapter.xcframework.zip",
            checksum: "710b29413a51c2ff828408fa0b7191a2a3b41da308e3b7e8dc70c4fe2df2f4bc"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdManagerAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/AppLovinMediationGoogleAdManagerAdapter.xcframework.zip",
            checksum: "a91d00a9024f80d96f2b04d51b9fe161a26b5d1377f270c3b35781eb3a6ca280"
        ),
        .binaryTarget(
            name: "AppLovinMediationIronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/AppLovinMediationIronSourceAdapter.xcframework.zip",
            checksum: "c4e1edd34a4a53e7f910110b9f9dffd6435e795ed0a8f062a0c007dda9ac8fe0"
        ),
        .binaryTarget(
            name: "AppLovinMediationUnityAdsAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/AppLovinMediationUnityAdsAdapter.xcframework.zip",
            checksum: "8628ccba5dcc5791f7b7533d0c3dc479ba1acea72289f97edb83ccb3e1300dc9"
        ),
        .binaryTarget(
            name: "AppLovinMediationVungleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/AppLovinMediationVungleAdapter.xcframework.zip",
            checksum: "7b5527b189e8cf7a1132d5b7ad2101fdf52aef935c27ba2b6567bf5027ca5a95"
        ),
        .binaryTarget(
            name: "AppLovinSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/AppLovinSDK.xcframework.zip",
            checksum: "25c465dc0f3ca0c9525c85f1cf7a129d341a1de24b4af2013f0a903e9c3ba4e4"
        ),
        .binaryTarget(
            name: "DTExchangeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/DTExchangeAdapter.xcframework.zip",
            checksum: "8994abfa5126b076074d333501be9f3099af57931d36105fc5ced94824fd5e6e"
        ),
        .binaryTarget(
            name: "FBAudienceNetwork",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/FBAudienceNetwork.xcframework.zip",
            checksum: "97828f36ecc5cb4602fc4acaa7856803768e722ecc4ddf059c71a829778cd740"
        ),
        .binaryTarget(
            name: "GoogleMobileAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/GoogleMobileAds.xcframework.zip",
            checksum: "c2a9b15b1fab33d743d58dddf55cebbac2b44b94b7350997d97d9c672f50b906"
        ),
        .binaryTarget(
            name: "IASDKCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/IASDKCore.xcframework.zip",
            checksum: "60175fefab0274425f4a7b36175c23e4b32d500c01ad86dfac6f8346068e0fc5"
        ),
        .binaryTarget(
            name: "InMobiAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/InMobiAdapter.xcframework.zip",
            checksum: "0884706ce528ef087a9562b79c6744776219eae7249975e66d5102e8f93f7895"
        ),
        .binaryTarget(
            name: "InMobiSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/InMobiSDK.xcframework.zip",
            checksum: "a827eb807de7713457f0e44dfd141a6674829de4fdd5c00bcf015427cf3b4a4c"
        ),
        .binaryTarget(
            name: "IronSource",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/IronSource.xcframework.zip",
            checksum: "6874c3e466db4633c314d2b21e7de7b776333bd4cc0a7586751f1a92e900c296"
        ),
        .binaryTarget(
            name: "IronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/IronSourceAdapter.xcframework.zip",
            checksum: "bc44774316be51392a6857884939f7ef1b6ba1cca9985c2d0347fc58a6e596ca"
        ),
        .binaryTarget(
            name: "LiftoffMonetizeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/LiftoffMonetizeAdapter.xcframework.zip",
            checksum: "d274d076871f294ecb7230e141b264e003a1a7211da5adf84e5e51257a490997"
        ),
        .binaryTarget(
            name: "MetaAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MetaAdapter.xcframework.zip",
            checksum: "78c0b4f254066d5df61f8dfdae15110126c8435c19372ca85f9f8e66e1ad8978"
        ),
        .binaryTarget(
            name: "MintegralAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MintegralAdapter.xcframework.zip",
            checksum: "420e7e53f544ae5dc12971f0f0fff472c39b54acbcc3ca652205cf644d7a2b48"
        ),
        .binaryTarget(
            name: "MTGSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MTGSDK.xcframework.zip",
            checksum: "e54c7df153adb836a930bcf8ddf98020d586231d0a004948ade66bbc6347baf4"
        ),
        .binaryTarget(
            name: "MTGSDKBanner",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MTGSDKBanner.xcframework.zip",
            checksum: "9c04718d63ac9107340ca360395580f8347f0e068ae8e01ccf32bd39807f4521"
        ),
        .binaryTarget(
            name: "MTGSDKBidding",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MTGSDKBidding.xcframework.zip",
            checksum: "15473bdbbec245aa95708e789137c9815a1fa05ca44caea7a1295cd1a5bd285b"
        ),
        .binaryTarget(
            name: "MTGSDKInterstitialVideo",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MTGSDKInterstitialVideo.xcframework.zip",
            checksum: "910525f39246b4d9936957933d5b63e1f0237ac1ab606273d6d90edaf3641457"
        ),
        .binaryTarget(
            name: "MTGSDKNativeAdvanced",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MTGSDKNativeAdvanced.xcframework.zip",
            checksum: "e3c61cf8611777b777adbf7a95e71a25b9bc3a297f90aba35770a5a814adb164"
        ),
        .binaryTarget(
            name: "MTGSDKNewInterstitial",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MTGSDKNewInterstitial.xcframework.zip",
            checksum: "805ca2aeb9c170d243e0cb2c187e28e5c7d216faa1dd4c4b117b50d208c9c002"
        ),
        .binaryTarget(
            name: "MTGSDKReward",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MTGSDKReward.xcframework.zip",
            checksum: "3394995d142d05f81def0eeff54cf5984b5df6a0d348609b54e30c68da52b20c"
        ),
        .binaryTarget(
            name: "MTGSDKSplash",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/MTGSDKSplash.xcframework.zip",
            checksum: "5245627bbca290e69b654f54bcd1bebe9339f1135d0ae7dd2004056f22df3a6e"
        ),
        .binaryTarget(
            name: "PAGAdSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/PAGAdSDK.xcframework.zip",
            checksum: "c1af38fe33f96de4b4860b57d7e25882fe0bb6c9d133efe80da9f3a7edc08628"
        ),
        .binaryTarget(
            name: "UnityAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/UnityAdapter.xcframework.zip",
            checksum: "acae75f7a5cd63a2d98b6595cf816ff6f38bab489f034c11ac75695615c91b65"
        ),
        .binaryTarget(
            name: "UnityAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/UnityAds.xcframework.zip",
            checksum: "6783e107b6c3ad6621e55e41498de17fb3e8de8f1d535d9da332b3a064d9efd1"
        ),
        .binaryTarget(
            name: "UnityRevenueAdManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/UnityRevenueAdManager.xcframework.zip",
            checksum: "b836ecb10253fa493f3d10df2d8a3d245e017aa33fe2413b91466f20530ee35d"
        ),
        .binaryTarget(
            name: "UserMessagingPlatform",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/UserMessagingPlatform.xcframework.zip",
            checksum: "0c153a20b2cdf2d3a14af976a1e05b98009a871da12573418dfc10592285db82"
        ),
        .binaryTarget(
            name: "VungleAdsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.2/VungleAdsSDK.xcframework.zip",
            checksum: "86d3c6ced1f9f8df8c4737d4489e6956118240148a6eb31d206f2da895533a1a"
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
