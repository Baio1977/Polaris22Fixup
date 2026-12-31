#!/bin/bash
# Downloads the official upstream dependencies into git-ignored folders.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ ! -d MacKernelSDK ]; then
  git clone --depth 1 https://github.com/acidanthera/MacKernelSDK.git MacKernelSDK
  rm -rf MacKernelSDK/.git
fi

if [ ! -d Lilu.kext ]; then
  url=$(curl -fsSL ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/acidanthera/Lilu/releases/latest \
    | grep -o '"browser_download_url": *"[^"]*DEBUG[^"]*\.zip"' | head -1 | cut -d'"' -f4)
  mkdir -p .deps
  curl -fsSL -o .deps/Lilu.zip "$url"
  unzip -q -o .deps/Lilu.zip 'Lilu.kext/*' -d .
fi
