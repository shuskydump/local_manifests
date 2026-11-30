#!/usr/bin/env bash
set -e

# Google Tensor G3 / Pixel 8 Series (akita, husky, shiba, zuma) Dependencies Clone Script for YAAP
# Branch: seventeen | Target Organization: https://github.com/shuskydump

DEPTH_ARG=""
DEFAULT_VENDOR_DEPTH="--depth 1"

if [ "$1" == "--depth" ] && [ -n "$2" ]; then
    DEPTH_ARG="--depth $2"
    DEFAULT_VENDOR_DEPTH="--depth $2"
elif [ "$1" == "--full" ]; then
    DEPTH_ARG=""
    DEFAULT_VENDOR_DEPTH=""
elif [ "$1" == "--shallow" ]; then
    DEPTH_ARG="--depth 1"
    DEFAULT_VENDOR_DEPTH="--depth 1"
fi

REPOS=(
    "android_hardware_google_interfaces:hardware/google/interfaces:seventeen"
    "android_device_google_akita:device/google/akita:seventeen"
    "android_device_google_shusky:device/google/shusky:seventeen"
    "android_device_google_zuma:device/google/zuma:seventeen"
    "android_device_google_akita-kernels:device/google/akita-kernels:17.0"
    "android_device_google_shusky-kernels:device/google/shusky-kernels:17.0"
    "proprietary_vendor_google_akita:vendor/google/akita:seventeen"
    "proprietary_vendor_google_husky:vendor/google/husky:seventeen"
    "proprietary_vendor_google_shiba:vendor/google/shiba:seventeen"
)

BASE_URL="https://github.com/shuskydump"

echo "=========================================================="
echo " Cloning Pixel 8 series repositories for YAAP (seventeen)..."
echo " Base Org: $BASE_URL"
echo "=========================================================="

for item in "${REPOS[@]}"; do
    IFS=":" read -r NAME DEST BRANCH <<< "$item"

    REPO_DEPTH="$DEPTH_ARG"
    if [ -z "$REPO_DEPTH" ] && [ "$1" != "--full" ]; then
        if [[ "$DEST" == vendor/* || "$DEST" == *kernels* ]]; then
            REPO_DEPTH="$DEFAULT_VENDOR_DEPTH"
        fi
    fi

    if [ -d "$DEST/.git" ]; then
        echo " [SKIP] $DEST already exists."
    else
        echo " [CLONE] $NAME ($BRANCH) -> $DEST ${REPO_DEPTH:-(full)}"
        mkdir -p "$(dirname "$DEST")"
        git clone --progress -b "$BRANCH" --single-branch $REPO_DEPTH "$BASE_URL/$NAME.git" "$DEST"
    fi
done

echo ""
echo "All repositories cloned successfully for YAAP!"
