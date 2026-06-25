// swift-tools-version:5.9
// Package.swift — remote binaryTargets from a PUBLIC repo (no Git LFS, no auth). Tag: v1.0.0-rc1.
import PackageDescription

let package = Package(
    name: "HUnifyFlutter",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "HUnifyFlutter",
            targets: [
                "HUnifyFlutter_App",
                "HUnifyFlutter_CwlCatchException",
                "HUnifyFlutter_CwlCatchExceptionSupport",
                "HUnifyFlutter_Flutter",
                "HUnifyFlutter_FlutterPluginRegistrant",
                "HUnifyFlutter_Mantle",
                "HUnifyFlutter_SDWebImage",
                "HUnifyFlutter_SDWebImageWebPCoder",
                "HUnifyFlutter_audio_session",
                "HUnifyFlutter_device_info_plus",
                "HUnifyFlutter_file_selector_ios",
                "HUnifyFlutter_flutter_image_compress_common",
                "HUnifyFlutter_image_picker_ios",
                "HUnifyFlutter_just_audio",
                "HUnifyFlutter_libwebp",
                "HUnifyFlutter_package_info_plus",
                "HUnifyFlutter_path_provider_foundation",
                "HUnifyFlutter_permission_handler_apple",
                "HUnifyFlutter_record_ios",
                "HUnifyFlutter_shared_preferences_foundation",
                "HUnifyFlutter_speech_to_text",
                "HUnifyFlutter_sqflite_darwin",
                "HUnifyFlutter_url_launcher_ios",
                "HUnifyFlutter_video_player_avfoundation",
                "HUnifyFlutter_wakelock_plus",
                "HUnifyFlutter_webview_flutter_wkwebview",
            ]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "HUnifyFlutter_App",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/App.xcframework.zip",
            checksum: "4fbd6adc5394fe2750b732dd901e35f6dc3a3d51be48dbfdc660d66a9afe8687"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_CwlCatchException",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/CwlCatchException.xcframework.zip",
            checksum: "abec5b0da1596d16176fa4c36cc6ac710172342efa944d9feab07f2466587485"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_CwlCatchExceptionSupport",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/CwlCatchExceptionSupport.xcframework.zip",
            checksum: "7d6851865e7a29411add2aaffecf8be8e5d025f19c7e84b171949d270edcc1c5"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_Flutter",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/Flutter.xcframework.zip",
            checksum: "2974b59402abb0195d77d0ba68e4dfa4737cc913bc367f7e641306ad1c60b9cf"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_FlutterPluginRegistrant",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/FlutterPluginRegistrant.xcframework.zip",
            checksum: "f501066073fbf1171c358a1eae38681cc3dfc6a8adf820a836d2f68b88d104ad"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_Mantle",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/Mantle.xcframework.zip",
            checksum: "5087107d6851b1b54056e1c29c0b04e9b162166fc7c0b98fe9c417c2857264e5"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_SDWebImage",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/SDWebImage.xcframework.zip",
            checksum: "4a3fa33cfa4831d9e917e94921f660222a4f838885c9e7fe93b03f1d3df6ad82"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_SDWebImageWebPCoder",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/SDWebImageWebPCoder.xcframework.zip",
            checksum: "892d7c6ffbb4c23b0c79ee99a0727424accca5ffca9006109e3b492a1521588d"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_audio_session",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/audio_session.xcframework.zip",
            checksum: "f865a5031c2ba7fe03d64381406ff69a6fdd8af357719de2e88cda942953860e"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_device_info_plus",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/device_info_plus.xcframework.zip",
            checksum: "9830f2cf53066857e7f60693d70111827bc90d084d18fe3dcb6d7888f94dd77a"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_file_selector_ios",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/file_selector_ios.xcframework.zip",
            checksum: "7dc1672cefcab429165e20d45246ae24d40f870080d96bfbb8bb6b0e339f5b6f"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_flutter_image_compress_common",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/flutter_image_compress_common.xcframework.zip",
            checksum: "99a2c3a852cf67220303d907e9d4a2516141032b7f93e816ab9a1f5d922f48f0"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_image_picker_ios",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/image_picker_ios.xcframework.zip",
            checksum: "78977249e2b2dd78379ce7bf506e4e0aa3b6ecf7db35c0c0e09a89b4263f8050"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_just_audio",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/just_audio.xcframework.zip",
            checksum: "f9f83e6f3768218e9f8f6f60d4a8a4ad9c6e224086eb9ad42719884f6e58c50a"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_libwebp",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/libwebp.xcframework.zip",
            checksum: "8ffd23d9d688c241dbd3fbf0435f449434dde04f6a905c1e1c38e0c63f618bd6"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_package_info_plus",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/package_info_plus.xcframework.zip",
            checksum: "4b3f5cbc2a7c84446bb2041c67eb57d9b1f32e958dc2ef31167b1f7412758522"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_path_provider_foundation",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/path_provider_foundation.xcframework.zip",
            checksum: "251ed3a828d945c39461520e891c5e50fe0144fda0307d8a52137b92b7d1572e"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_permission_handler_apple",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/permission_handler_apple.xcframework.zip",
            checksum: "6b0cf1573091712cf54606e2ce07b861b7c1df041652547035a048d599d283fd"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_record_ios",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/record_ios.xcframework.zip",
            checksum: "db0c5d45ea633368b4258e2ba157d520c9581b728c91da3f08e17c749a42d282"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_shared_preferences_foundation",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/shared_preferences_foundation.xcframework.zip",
            checksum: "8f61aba8e1224e04dd05ccfbbfa93bb59952a60ef6a3ac6a978c580db8ca3506"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_speech_to_text",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/speech_to_text.xcframework.zip",
            checksum: "f3bb7b1c2351b14826ab67271c1fd075553575eb213ccc2abb1868d0a1ff860a"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_sqflite_darwin",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/sqflite_darwin.xcframework.zip",
            checksum: "0f12d322cb4e08e9cdf114c2d2cc194b0cf30519d46e8193f538c1f78d4e571f"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_url_launcher_ios",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/url_launcher_ios.xcframework.zip",
            checksum: "231afd4810beb5980f6b81acd5b81566963bd62b85715f56b07a41d055f7109f"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_video_player_avfoundation",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/video_player_avfoundation.xcframework.zip",
            checksum: "e93deee288464186d977c0aac6533a74d45be4cfbf0867197ae5dd453b190d1e"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_wakelock_plus",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/wakelock_plus.xcframework.zip",
            checksum: "0727f5b4117d330fc0a066cf09155118c969c255a2188d5b7b99f9e7435a762b"
        ),
        .binaryTarget(
            name: "HUnifyFlutter_webview_flutter_wkwebview",
            url: "https://github.com/Mohammad-amleh/Test-Spm/releases/download/v1.0.0-rc1/webview_flutter_wkwebview.xcframework.zip",
            checksum: "5b681c8f33b65625949a7eebe08b269be2b06caacde0d267bdee19a387e145a5"
        ),
    ]
)
