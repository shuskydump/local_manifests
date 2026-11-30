#!/usr/bin/env bash
# Update and reset all repositories from shuskydump

REPOS=(
    "hardware/google/interfaces:seventeen"
    "device/google/akita:seventeen"
    "device/google/shusky:seventeen"
    "device/google/zuma:seventeen"
    "device/google/akita-kernels:17.0"
    "device/google/shusky-kernels:17.0"
    "vendor/google/akita:seventeen"
    "vendor/google/husky:seventeen"
    "vendor/google/shiba:seventeen"
)

echo "=========================================================="
echo " Updating all repositories from shuskydump..."
echo "=========================================================="

for item in "${REPOS[@]}"; do
    IFS=":" read -r DEST BRANCH <<< "$item"
    if [ -d "$DEST/.git" ]; then
        echo "Updating $DEST ($BRANCH)..."
        git -C "$DEST" fetch origin "$BRANCH"
        git -C "$DEST" checkout -B "$BRANCH" FETCH_HEAD
        git -C "$DEST" reset --hard FETCH_HEAD
    else
        echo "Warning: $DEST does not exist."
    fi
done

echo ""
echo "All repositories updated and synced to latest origin!"
