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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/AppLovinAdapter.xcframework.zip",
            checksum: "4bdd4ca6e827ec167b9602fc644256dd27566dc282e1fa984ecc27207ccf3ef4"
        ),
        .binaryTarget(
            name: "AppLovinMediationByteDanceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/AppLovinMediationByteDanceAdapter.xcframework.zip",
            checksum: "063617a87bce83e34cc40029d9f01f112092f15e1f79017ecb0b95d0bf61189b"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/AppLovinMediationGoogleAdapter.xcframework.zip",
            checksum: "464864d3dac62c31c578d0a8e0fc7c71c4efba3ba18d622affb76f677406cf05"
        ),
        .binaryTarget(
            name: "AppLovinMediationGoogleAdManagerAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/AppLovinMediationGoogleAdManagerAdapter.xcframework.zip",
            checksum: "2add9df75795d6ac8eafeefe4a2b61c82177feed7a53446600b7df4c6ef2a93d"
        ),
        .binaryTarget(
            name: "AppLovinMediationIronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/AppLovinMediationIronSourceAdapter.xcframework.zip",
            checksum: "c3b0bc5df30b8535e2fd7c582f8947f8e5fe70a69ac554834fadb1eaee9a7f82"
        ),
        .binaryTarget(
            name: "AppLovinMediationUnityAdsAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/AppLovinMediationUnityAdsAdapter.xcframework.zip",
            checksum: "69c46f933c0e91528ff3ca5a879ffe0e3c27d852aa509f9e0d79ecbc4390555f"
        ),
        .binaryTarget(
            name: "AppLovinMediationVungleAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/AppLovinMediationVungleAdapter.xcframework.zip",
            checksum: "32d705d6793ca780adfee9c5008656db20625409b3a304ade48e8ee8d87d3d70"
        ),
        .binaryTarget(
            name: "AppLovinSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/AppLovinSDK.xcframework.zip",
            checksum: "75748b61470c9b98125fde272b8f242ceb18e1474b81134a62434fad35086efc"
        ),
        .binaryTarget(
            name: "DTExchangeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/DTExchangeAdapter.xcframework.zip",
            checksum: "ef10fc32f85ac029bb01ab8d71ec0b5f891a05e555ede4480c32ed6780fdffc3"
        ),
        .binaryTarget(
            name: "FBAudienceNetwork",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/FBAudienceNetwork.xcframework.zip",
            checksum: "4534501a94642a0d19ec4c92788870243e3be59f40f3f02f5666ae2c4655fff2"
        ),
        .binaryTarget(
            name: "GoogleMobileAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/GoogleMobileAds.xcframework.zip",
            checksum: "79a9f2dda36aedd9b17001789ccf5764e0758fb77dce99c603bb277d65acf2c5"
        ),
        .binaryTarget(
            name: "IASDKCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/IASDKCore.xcframework.zip",
            checksum: "d5b26be0b40ca2bfddac1308c1939640b5b5423b716c1dfaf6a50449e567f61c"
        ),
        .binaryTarget(
            name: "InMobiAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/InMobiAdapter.xcframework.zip",
            checksum: "b0a7d30c69a5f4449e5ca2af4c5ceb899920a84825b79bd1360971eda5ba9330"
        ),
        .binaryTarget(
            name: "InMobiSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/InMobiSDK.xcframework.zip",
            checksum: "7592baf5ab29e9679fa1a4a2cfae887e4b8bb409f7a77295c059acd33b570a61"
        ),
        .binaryTarget(
            name: "IronSource",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/IronSource.xcframework.zip",
            checksum: "c07f804f9d7646c5dad7efaf89b602964f7c52bef5951d5c9649198e7008efd1"
        ),
        .binaryTarget(
            name: "IronSourceAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/IronSourceAdapter.xcframework.zip",
            checksum: "1d20d933dea353f043ea39728af1ef71a46a6a69cb43a3b35e45b89598cf0cf9"
        ),
        .binaryTarget(
            name: "LiftoffMonetizeAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/LiftoffMonetizeAdapter.xcframework.zip",
            checksum: "2ff29704fcd030c2ad27bb41ec556c2f8cfdac2eddad345b836eac0c3631b821"
        ),
        .binaryTarget(
            name: "MetaAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MetaAdapter.xcframework.zip",
            checksum: "f7874d7de545ce6048fbefb4389217e7cb0e6504d6f5f49effdbb12170cbd371"
        ),
        .binaryTarget(
            name: "MintegralAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MintegralAdapter.xcframework.zip",
            checksum: "6589d5347984be02859664505c2260a8b813b1aa8a695595fe1aa693c299db42"
        ),
        .binaryTarget(
            name: "MTGSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MTGSDK.xcframework.zip",
            checksum: "c167b6b6e65bca46b99e80363f65f72a02eeccc5650489e22fbc50f3f0c3eb53"
        ),
        .binaryTarget(
            name: "MTGSDKBanner",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MTGSDKBanner.xcframework.zip",
            checksum: "06be53044a177a91bcae5cafacd30d46b03d13816f3798bdedcfd97356e58a1a"
        ),
        .binaryTarget(
            name: "MTGSDKBidding",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MTGSDKBidding.xcframework.zip",
            checksum: "0159c08ae53da23d2a267ca5bf3208e9eb436263dbf5562ec1aa9f17a0756acd"
        ),
        .binaryTarget(
            name: "MTGSDKInterstitialVideo",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MTGSDKInterstitialVideo.xcframework.zip",
            checksum: "ae9f519becfb89b0450361bcbc0f4aca2d4e1f701ad27dcb538ad202bc5fdc9d"
        ),
        .binaryTarget(
            name: "MTGSDKNativeAdvanced",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MTGSDKNativeAdvanced.xcframework.zip",
            checksum: "cae3b4d8a3f3a94405283bea16b52e714351f5add04f3ca2c9c0bee3e9d2a209"
        ),
        .binaryTarget(
            name: "MTGSDKNewInterstitial",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MTGSDKNewInterstitial.xcframework.zip",
            checksum: "a61b1b6ede9b7487906f0bab82297c6dc3bfb2d9be65798f16299fef57814276"
        ),
        .binaryTarget(
            name: "MTGSDKReward",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MTGSDKReward.xcframework.zip",
            checksum: "37e9c7f483ceb607f136f2dc8ce953d4287e71960981f3efc044f3393bba1d33"
        ),
        .binaryTarget(
            name: "MTGSDKSplash",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/MTGSDKSplash.xcframework.zip",
            checksum: "2b7f1f88b96301f524d2e831856a6912d76efa893f501059911183376c93c79b"
        ),
        .binaryTarget(
            name: "PAGAdSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/PAGAdSDK.xcframework.zip",
            checksum: "c7a65f380f5a76223e495359dc11a4ba6c5761b60a8e2404d523f8d093c03621"
        ),
        .binaryTarget(
            name: "UnityAdapter",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/UnityAdapter.xcframework.zip",
            checksum: "79e3b68231f7d605712b745bb672ed713a6d53ce16d54f9a168e6d191a79709f"
        ),
        .binaryTarget(
            name: "UnityAds",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/UnityAds.xcframework.zip",
            checksum: "ce207bbb29d377ba1ac4771b9771ad6a44fd1ce89b8a492c4a88e80301b3f65f"
        ),
        .binaryTarget(
            name: "UnityRevenueAdManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/UnityRevenueAdManager.xcframework.zip",
            checksum: "b80f26d8048715d45fa59685d55181b6e994637c98d7bcb70f618170c20312de"
        ),
        .binaryTarget(
            name: "UserMessagingPlatform",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/UserMessagingPlatform.xcframework.zip",
            checksum: "f4649032cbd6f2e7bb5ac0184d9b4dc8224aa93829b7ce2a4fee9f7268c10d08"
        ),
        .binaryTarget(
            name: "VungleAdsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityRevenueAdManager/2.0.3-dev-1481418/VungleAdsSDK.xcframework.zip",
            checksum: "2fba2645d4887acfadb87e5331942b2c505b5ed485f84066a83a771b0dbfbc18"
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
