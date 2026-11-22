#!/usr/bin/env bash
# Update and reset all 8 repositories from shuskydump

REPOS=(
    "device/google/akita:17.0"
    "device/google/shusky:17.0"
    "device/google/zuma:17.0"
    "device/google/akita-kernels:17.0"
    "device/google/shusky-kernels:17.0"
    "vendor/google/akita:lineage-24.0"
    "vendor/google/husky:lineage-24.0"
    "vendor/google/shiba:lineage-24.0"
    "vendor/sony/dolby:seventeen"
    "packages/apps/LunarisDolby:seventeen"
)

echo "=========================================================="
echo " Updating all repositories from shuskydump..."
echo "=========================================================="

for item in "${REPOS[@]}"; do
    IFS=":" read -r DEST BRANCH <<< "$item"
    if [ -d "$DEST/.git" ]; then
        echo "Updating $DEST ($BRANCH)..."
        git -C "$DEST" fetch origin "$BRANCH"
        git -C "$DEST" reset --hard "origin/$BRANCH"
    else
        echo "Warning: $DEST does not exist."
    fi
done

echo ""
echo "All repositories updated and synced to latest origin!"
