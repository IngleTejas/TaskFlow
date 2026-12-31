#!/usr/bin/env bash
set -euo pipefail

FLUTTER_VERSION="3.29.2"
FLUTTER_DIR="/tmp/flutter-${FLUTTER_VERSION}"
ARCHIVE="/tmp/flutter.tar.xz"

if [ ! -x "${FLUTTER_DIR}/bin/flutter" ]; then
  echo "Downloading Flutter ${FLUTTER_VERSION}..."
  curl -fsSL "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" -o "${ARCHIVE}"

  if command -v xz >/dev/null 2>&1; then
    tar -xJf "${ARCHIVE}" -C /tmp
  else
    python3 -c "import tarfile; tarfile.open('${ARCHIVE}', 'r:xz').extractall('/tmp')"
  fi

  mv /tmp/flutter "${FLUTTER_DIR}"
  rm -f "${ARCHIVE}"
fi

export PATH="${FLUTTER_DIR}/bin:${PATH}"
export PUB_CACHE="/tmp/.pub-cache"
export CI=true

git config --global --add safe.directory "${FLUTTER_DIR}" || true

flutter --version --suppress-analytics
flutter pub get
flutter build web --release
