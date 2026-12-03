# flutter_liveness_detection_randomized_plugin_example

Demonstrates how to use the flutter_liveness_detection_randomized_plugin plugin.

## iOS setup (required before running on iOS)

The ML Kit model file is not committed. Download it once after cloning:

```
cd ios
./download_mlkit_bundles.sh
```

Without it the iOS build fails with `Build input file cannot be found: .../mlkit_bundles/GoogleMVFaceDetectorResources.bundle`.
To run on a physical device, also select your own Team and a unique Bundle Identifier in Xcode (Runner > Signing & Capabilities).

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
