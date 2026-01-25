# Snappers SDK Example

This is an example iOS application demonstrating the integration of Snappers SDK 1.12.0.

## Project Details

- **Bundle Identifier**: `tv.snappers.SnappersSdkExample`
- **Platform**: iOS 16.0+
- **Snappers SDK Version**: 1.12.0

## Configuration

The app is configured with the following Snappers credentials:

```swift
let snappersConfig = SnappersConfiguration(
    affiliateCode: "cha14",
    affiliateSecret: "93FWn9ijPeVclL5Fc54pygAA",
    allowSnappersdismissal: false,
    snappersTermsUrl: "https://www.snappers.tv/termsch14",
    disableLoginPageDismissal: true,
    customerSupportEmail: "hafaka@now14.co.il",
    tutorialVideoUrl: "https://youtu.be/ByKd2_6Qm_Q"
)
```

## Dependencies

- **SnappersSDK** (1.12.0)
- **GoogleMaps** (~> 9.2.0)
- **GeoFire** (via GitHub)
- Firebase suite (Auth, Database, Firestore, Messaging, Storage, etc.)
- And other supporting libraries

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/digitalmidges/snappers-sdk-example.git
   cd snappers-sdk-example
   ```

2. Install CocoaPods dependencies:
   ```bash
   pod install
   ```

3. Open the workspace:
   ```bash
   open SnappersSdkExample.xcworkspace
   ```

4. Build and run the project in Xcode

## Requirements

- Xcode 15.0+
- CocoaPods
- iOS 16.0+ deployment target

## Permissions

The app requests the following permissions:

- **Camera**: For recording and broadcasting videos
- **Microphone**: For recording audio
- **Location**: For matching relevant events based on user location
- **Photo Library**: For uploading pre-recorded videos

## Notes

- This is an example/test application using Channel 14's affiliate credentials
- The simulator build excludes arm64 architecture for compatibility with the Snappers SDK XCFramework
- Swift version is set to 5.0 for compatibility

## License

This is an example project for demonstration purposes.
