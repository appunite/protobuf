# Swift Package Manager support for the Objective-C runtime

This branch (`spm-objc-3.27.1`) is based on upstream tag `v27.1`, which is the
source of CocoaPods `Protobuf` **3.27.1** (see `Protobuf.podspec` at the
repository root — `s.version = '3.27.1'`, `:tag => "v27.1"`).

It adds, without modifying any upstream source file:

- `Package.swift` — an SPM manifest exposing the Objective-C runtime as
  library product **`Protobuf`** (target `Protobuf`). Sources and the
  `GPBProtocolBuffers.m` exclusion mirror the podspec.
- `spm/include/` — shim headers so consumers can use either import spelling
  that protoc-generated code emits:
  - `#import <Protobuf/GPBProtocolBuffers.h>` (also `"Protobuf/…"`), via
    `spm/include/Protobuf/*.h`
  - `#import "GPBProtocolBuffers.h"` (also `<GPB…h>`), via `spm/include/*.h`

  Both flavors of `GPB_USE_PROTOBUF_FRAMEWORK_IMPORTS` in generated code work,
  so consumers do not need to define that macro.

## Manual Reference Counting / consuming this package

The runtime is MRC (`requires_arc = false` in the podspec), so the target
passes `-fno-objc-arc` through `cSettings.unsafeFlags`. SwiftPM rejects
`unsafeFlags` in dependencies required by **version**; depend on this package
**by revision (commit SHA)** or branch instead, e.g.:

```swift
.package(url: "https://github.com/appunite/protobuf.git",
         revision: "<commit sha of this branch>")
```

## Updating to a newer runtime

Rebase or recreate the branch on the new upstream tag, regenerate the shims in
`spm/include/` from `objectivec/*.h` + `objectivec/google/protobuf/*.pbobjc.h`,
and diff `Protobuf.podspec` for source/exclude list changes.
