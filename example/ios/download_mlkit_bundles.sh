#!/bin/bash
#
# Downloads the ML Kit face detection model bundle that the Swift Package Manager
# build does not copy into the app automatically, and places it in ./mlkit_bundles,
# where the Runner target expects it (Build Phases > Copy Bundle Resources).
#
# The bundle is a large model file, so it is not committed. Run this once after
# cloning (and again if the ML Kit version changes):
#
#   cd example/ios
#   ./download_mlkit_bundles.sh [version]     # default: 9.0.3
#
# It comes from the d-date/google-mlkit-swiftpm release that provides the ML Kit
# frameworks.

set -e

VERSION="${1:-9.0.3}"
BUNDLE="GoogleMVFaceDetectorResources.bundle"
URL="https://github.com/d-date/google-mlkit-swiftpm/releases/download/${VERSION}/${BUNDLE}.zip"
DEST_DIR="$(cd "$(dirname "$0")" && pwd)/mlkit_bundles"

echo "Downloading ${BUNDLE} (ML Kit ${VERSION}) into ${DEST_DIR} ..."
mkdir -p "${DEST_DIR}"
TMP="$(mktemp -d)"
curl -fL -o "${TMP}/${BUNDLE}.zip" "${URL}"
rm -rf "${DEST_DIR}/${BUNDLE}"
unzip -q -o "${TMP}/${BUNDLE}.zip" -d "${DEST_DIR}"
rm -rf "${TMP}"
echo "Done:"
ls -1 "${DEST_DIR}"
