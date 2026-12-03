## 1.0.7 🚀

- 🍎 iOS: add Swift Package Manager support (CocoaPods integration of the plugin itself is still supported)
- 📦 Update `google_mlkit_face_detection` from 0.13.1 to ^1.0.3 (SPM-based, Apple Silicon simulator support on iOS 26+)
- 📦 Require `screen_brightness` ^2.1.10 (SPM warning fix)
- ⚠️ iOS requires deployment target 15.0 or higher, and Flutter 3.44.0 or newer
- ⚠️ iOS apps must add the `-ObjC` and `-all_load` linker flags and copy `GoogleMVFaceDetectorResources.bundle` into the Runner target, otherwise the camera screen can crash (`unrecognized selector`) or face detection fails. See the README (Platform Setup > iOS)
- 🛠️ iOS: log a clear message at startup when the ML Kit model bundle is missing
- 🛠️ Fix front camera preview being flipped twice on iOS and Android (looked like a rear camera with left and right reversed)
- 🛠️ Add option to skip detection steps (`allowDetectionSteps`) and step label visibility toggle
- 🛠️ Improve `CameraImage` to `InputImage` conversion and image format handling
- 🤖 Android: compile against API 36
- 📦 Allow `equatable` 3

## 1.0.6 🚀

- 🛠️ Fix image format handling that broke face detection in some apps
- 🎨 Update liveness thresholds, mirrored camera preview and overlay styles
- 📦 Update dependencies

## 1.0.5 🚀

- 🛠️ Improve security liveness challenge
- 🎨 Add set to max brightness option
- 🛠️ Update readme.md

## 1.0.4 🚀

- ⚡ Improved performance during liveness challenge verification
- 🎭 Customizable liveness challenge labels
- ⏳ Flexible security verification duration
- 🎲 Adjustable number of liveness challenges

## 1.0.3 🚀

- 🛠️ Adjust to compatible camera dependency to prevent face not found
- 🔐 Ajdust threshold for smile and look down challenge
- 🎨 Add showCurrentStep parameter (default : false)
- 🎨 Add Light and Dark mode

## 1.0.2 🚀

### Update README.md

- 🛠️ Update readme.md file

## 1.0.1 🚀

### Update dependencies 🛠️

- 🛠️ Update camera dependencies and also add camera_android_camerax for better experience while using liveness detection

## 1.0.0 🚀

### Introducing Flutter Liveness Detection Randomized Plugin! 

✨ First Major Release Highlights:
- 🎯 Smart Liveness Detection System
- 🎲 Dynamic Random Challenge Generator
- 🔐 Enhanced Security Protocols
- 📱 Cross-Platform Support (iOS & Android)
- ⚡ Real-time Processing
- 🎨 Sleek & Modern UI
- 🛠️ Developer-Friendly Integration

Ready to revolutionize your biometric authentication? Let's make your app more secure! 💪