// swift-tools-version:5.9
// Swift Package Manager manifest for the Protocol Buffers Objective-C runtime.
//
// Provenance: protobuf tag v27.1, which is CocoaPods `Protobuf` version 3.27.1
// (see Protobuf.podspec at this tag). Source/exclude lists mirror the podspec:
//   - sources:  objectivec/*.m, excluding GPBProtocolBuffers.m (umbrella
//               implementation file; compiling it would duplicate symbols)
//   - public headers: objectivec/*.h and objectivec/google/protobuf/*.pbobjc.h,
//               exposed via shim headers in spm/include so that both
//               `#import <Protobuf/GPBProtocolBuffers.h>` and
//               `#import "GPBProtocolBuffers.h"` resolve for consumers.
//
// IMPORTANT: The runtime is Manual Reference Counting (requires_arc = false in
// the podspec), so the target passes -fno-objc-arc via unsafeFlags. Packages
// using unsafeFlags cannot be consumed as *versioned* dependencies; consume
// this package pinned by revision (commit SHA) or branch instead.
import PackageDescription

let package = Package(
    name: "Protobuf",
    platforms: [
        .iOS(.v15),
        .macOS(.v10_15),
        .tvOS(.v15),
        .watchOS(.v8),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "Protobuf", targets: ["Protobuf"])
    ],
    targets: [
        .target(
            name: "Protobuf",
            path: ".",
            sources: [
                "objectivec/GPBAny.pbobjc.m",
                "objectivec/GPBApi.pbobjc.m",
                "objectivec/GPBArray.m",
                "objectivec/GPBCodedInputStream.m",
                "objectivec/GPBCodedOutputStream.m",
                "objectivec/GPBDescriptor.m",
                "objectivec/GPBDictionary.m",
                "objectivec/GPBDuration.pbobjc.m",
                "objectivec/GPBEmpty.pbobjc.m",
                "objectivec/GPBExtensionInternals.m",
                "objectivec/GPBExtensionRegistry.m",
                "objectivec/GPBFieldMask.pbobjc.m",
                "objectivec/GPBMessage.m",
                "objectivec/GPBRootObject.m",
                "objectivec/GPBSourceContext.pbobjc.m",
                "objectivec/GPBStruct.pbobjc.m",
                "objectivec/GPBTimestamp.pbobjc.m",
                "objectivec/GPBType.pbobjc.m",
                "objectivec/GPBUnknownField.m",
                "objectivec/GPBUnknownFieldSet.m",
                "objectivec/GPBUtilities.m",
                "objectivec/GPBWellKnownTypes.m",
                "objectivec/GPBWireFormat.m",
                "objectivec/GPBWrappers.pbobjc.m",
            ],
            resources: [
                .copy("PrivacyInfo.xcprivacy")
            ],
            publicHeadersPath: "spm/include",
            cSettings: [
                .headerSearchPath("objectivec"),
                .unsafeFlags(["-fno-objc-arc"]),
            ]
        )
    ]
)
