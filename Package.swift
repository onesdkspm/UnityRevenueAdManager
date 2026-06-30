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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/AppLovinAdapter.xcframework.zip",
            checksum: "c8812b772af1737b035c128402e221b54fbd60f297b661bddeefefcb41c95338"
        ),
        .binaryTarget(
            name: "AppLovinMediationByteDanceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/AppLovinMediationByteDanceAdapter.xcframework.zip",
            checksum: "c145c7b412df489a032cf12dbbe480319486824390418b1c4b8433170d197dfe"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/AppLovinMediationGoogleAdapter.xcframework.zip",
            checksum: "04dede1db0e8334007e665f719f849b8d4d92d144f09c97ec9c5145bec5648ac"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdManagerAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/AppLovinMediationGoogleAdManagerAdapter.xcframework.zip",
            checksum: "74441c4e0aebf216888eeab7f2fb892ad7901072bae3a8db326362f1c9436e0c"
        ),
        .binaryTarget(
            name: "AppLovinMediationIronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/AppLovinMediationIronSourceAdapter.xcframework.zip",
            checksum: "e5a1cf948466a4f9de0c31cfed34152741b84e5694543380d079bf0bea97bc73"
        ),
        .binaryTarget(
            name: "AppLovinMediationUnityAdsAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/AppLovinMediationUnityAdsAdapter.xcframework.zip",
            checksum: "b0a9e8587b5f8972c0a4424ee74b048f6f2bf338a51f1ba1b8b15d8f2a722fe0"
        ),
        .binaryTarget(
            name: "AppLovinMediationVungleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/AppLovinMediationVungleAdapter.xcframework.zip",
            checksum: "ba3eeee0dd98284ec3b6cec9c0d51f2a7eb404f4e9b05e5fae767b66c2c536b8"
        ),
        .binaryTarget(
            name: "AppLovinSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/AppLovinSDK.xcframework.zip",
            checksum: "f9003fe446af7523b1e1f178a84e58b08c3a9cdf9979de6097ef78b5036af742"
        ),
        .binaryTarget(
            name: "DTExchangeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/DTExchangeAdapter.xcframework.zip",
            checksum: "8e73b55e1d2b41676271dd9db6e6bd2eb6a9283463da939880224fb01f17cbe0"
        ),
        .binaryTarget(
            name: "FBAudienceNetwork",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/FBAudienceNetwork.xcframework.zip",
            checksum: "f17b73a0103876a68a3cd602c64f0b0c2c0206bc1d74793516c9823c3d987732"
        ),
        .binaryTarget(
            name: "GoogleMobileAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/GoogleMobileAds.xcframework.zip",
            checksum: "d61900103c333564a2dff80da6310edcaf9b98483c6a792c27e3e1aa2b9560bb"
        ),
        .binaryTarget(
            name: "IASDKCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/IASDKCore.xcframework.zip",
            checksum: "d44d830dfedecf05a41a371c34dc013f51709a5cfb505323481de22328ccbec8"
        ),
        .binaryTarget(
            name: "InMobiAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/InMobiAdapter.xcframework.zip",
            checksum: "fbe8a2d811eb8c56159a7b92f6e21ed5a663b405fc95fc6700a19f1c1f8d47e6"
        ),
        .binaryTarget(
            name: "InMobiSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/InMobiSDK.xcframework.zip",
            checksum: "b13e6317d7adda0305cc7499693ff08155224fc79eece4ad859a819721f0a68f"
        ),
        .binaryTarget(
            name: "IronSource",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/IronSource.xcframework.zip",
            checksum: "dc078228c7ca71d2a72d617a7b57e355e2b07d2b7a0100063c70db6fae663843"
        ),
        .binaryTarget(
            name: "IronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/IronSourceAdapter.xcframework.zip",
            checksum: "9382979b482010bf11a7a95b8144f5d0960b2a4553c9d4cb7f73d73121f252e8"
        ),
        .binaryTarget(
            name: "LiftoffMonetizeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/LiftoffMonetizeAdapter.xcframework.zip",
            checksum: "efabb2cd0a76b72fa5204d737287394ba07c3caf85b4aa22f95dfd750999701a"
        ),
        .binaryTarget(
            name: "MetaAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MetaAdapter.xcframework.zip",
            checksum: "014b24354a6220614ab7b5ef8f29161d2b2299e4249a98e37a08443553baeecf"
        ),
        .binaryTarget(
            name: "MintegralAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MintegralAdapter.xcframework.zip",
            checksum: "5f16e5ae71e0ef499b5a25915d90ff76f3a456be6a8f2c3d7d1db1bb6c9ff018"
        ),
        .binaryTarget(
            name: "MTGSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MTGSDK.xcframework.zip",
            checksum: "1c9dda01942a20bae36e34f15cb0532c8f49a3a15ffcf6e30f4a75ae53d98613"
        ),
        .binaryTarget(
            name: "MTGSDKBanner",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MTGSDKBanner.xcframework.zip",
            checksum: "333a15a310c655955f4e0b194977124c22b0963f31ea9531739179fc6605e26b"
        ),
        .binaryTarget(
            name: "MTGSDKBidding",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MTGSDKBidding.xcframework.zip",
            checksum: "ba1c5b2a1fbb766ba4e8ebda7c45a2ce47d30bcc72c1a1cf9d7f0b9622eee1ab"
        ),
        .binaryTarget(
            name: "MTGSDKInterstitialVideo",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MTGSDKInterstitialVideo.xcframework.zip",
            checksum: "88bfba7bdfcb4bf3b1dbcecfa33298f4e90964475dfbb68cc96bdc6545fd5b7e"
        ),
        .binaryTarget(
            name: "MTGSDKNativeAdvanced",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MTGSDKNativeAdvanced.xcframework.zip",
            checksum: "608849aee6a56cacf8c105845ab23704d66325e4108c3f4b2bd03d4cc1380ed5"
        ),
        .binaryTarget(
            name: "MTGSDKNewInterstitial",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MTGSDKNewInterstitial.xcframework.zip",
            checksum: "2e7a5d22f5496e92661765721b66643d21ee7657128a0913651889fef5efd499"
        ),
        .binaryTarget(
            name: "MTGSDKReward",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MTGSDKReward.xcframework.zip",
            checksum: "681062ada92ce1bef38b3cf8b208419b4c3e7ee19ba9ed8d2156e0da1af499c8"
        ),
        .binaryTarget(
            name: "MTGSDKSplash",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/MTGSDKSplash.xcframework.zip",
            checksum: "3a705ef3a4f3209e539cff095cf27fc3302ce52e002dedf4b7d022c3353f9183"
        ),
        .binaryTarget(
            name: "PAGAdSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/PAGAdSDK.xcframework.zip",
            checksum: "9e8011b6047e91e90c02937efc7c81dfd66e3e7389ee45a352a44cb7a2406517"
        ),
        .binaryTarget(
            name: "UnityAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/UnityAdapter.xcframework.zip",
            checksum: "5a21cf0d9ef2105ffd884d7644cfe3f79b11eec53abff9d032b310f201477463"
        ),
        .binaryTarget(
            name: "UnityAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/UnityAds.xcframework.zip",
            checksum: "b7ea3104bc42f096a1c92039308ed915eba56758d8af0543cf9d52f01e1952e0"
        ),
        .binaryTarget(
            name: "UnityRevenueAdManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/UnityRevenueAdManager.xcframework.zip",
            checksum: "af129f4c2757e96067e31ed2156bc7fb67f4410d00667fd7ae8812a3b7318459"
        ),
        .binaryTarget(
            name: "UserMessagingPlatform",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/UserMessagingPlatform.xcframework.zip",
            checksum: "31ce6919deb680da87be72c5feea2176a8f43e0a816ac64578f1af1d2f43f5e4"
        ),
        .binaryTarget(
            name: "VungleAdsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/1.0.4-dev-1474851/VungleAdsSDK.xcframework.zip",
            checksum: "af30ac9240485ef41388c21d2cc9b4b4b19b702a845f6e0695829506d98c059b"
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
