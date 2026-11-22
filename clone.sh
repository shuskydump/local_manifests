#!/usr/bin/env bash
set -e

# Google Tensor G3 / Pixel 8 Series (akita, husky, shiba, zuma) Dependencies Clone Script
# Target Organization: https://github.com/shuskydump

DEPTH_ARG=""
if [ "$1" == "--depth" ] && [ -n "$2" ]; then
    DEPTH_ARG="--depth $2"
elif [ "$1" == "--shallow" ]; then
    DEPTH_ARG="--depth 1"
fi

REPOS=(
    "android_device_google_akita:device/google/akita:17.0"
    "android_device_google_shusky:device/google/shusky:17.0"
    "android_device_google_zuma:device/google/zuma:17.0"
    "android_device_google_akita-kernels:device/google/akita-kernels:17.0"
    "android_device_google_shusky-kernels:device/google/shusky-kernels:17.0"
    "proprietary_vendor_google_akita:vendor/google/akita:lineage-24.0"
    "proprietary_vendor_google_husky:vendor/google/husky:lineage-24.0"
    "proprietary_vendor_google_shiba:vendor/google/shiba:lineage-24.0"
    "proprietary_vendor_sony_dolby:vendor/sony/dolby:seventeen"
    "android_packages_apps_LunarisDolby:packages/apps/LunarisDolby:seventeen"
)

BASE_URL="https://github.com/shuskydump"

echo "=========================================================="
echo " Cloning all 10 repositories for Pixel 8 / 8 Pro / 8a (zuma)..."
echo " Base Org: $BASE_URL"
echo "=========================================================="

for item in "${REPOS[@]}"; do
    IFS=":" read -r NAME DEST BRANCH <<< "$item"

    if [ -d "$DEST/.git" ]; then
        echo " [SKIP] $DEST already exists."
    else
        echo " [CLONE] $NAME ($BRANCH) -> $DEST"
        mkdir -p "$(dirname "$DEST")"
        git clone --progress -b "$BRANCH" --single-branch $DEPTH_ARG "$BASE_URL/$NAME.git" "$DEST"
    fi
done

echo ""
echo "All repositories cloned successfully!"
