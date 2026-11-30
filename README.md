# Pixel 8 Series / Tensor G3 (`shusky` / `akita` / `zuma`) - Local Manifest (`lineage-24.0`)

Universal local manifest and dependency scripts to set up all device, vendor, and kernel repositories needed for Pixel 8 (`shiba`), Pixel 8 Pro (`husky`), and Pixel 8a (`akita`) powered by Google Tensor G3 (`zuma`).

All repositories are hosted under the [**shuskydump**](https://github.com/shuskydump) organization on branch `lineage-24.0`.

---

## Supported Devices

| Device | Codename | SoC | Product Makefile | Common Tree |
|---|---|---|---|---|
| **Pixel 8** | `shiba` | Tensor G3 (`zuma`) | `device/google/shusky` | `device/google/shusky` |
| **Pixel 8 Pro** | `husky` | Tensor G3 (`zuma`) | `device/google/shusky` | `device/google/shusky` |
| **Pixel 8a** | `akita` | Tensor G3 (`zuma`) | `device/google/akita` | `device/google/akita` |

---

## Setup & Sync Guide

### 1. Initialize ROM Tree
```bash
repo init -u <ROM_MANIFEST_URL> -b <BRANCH> --git-lfs
```

### 2. Add Local Manifest
Clone this repository into your ROM source root under `.repo/local_manifests/`:
```bash
git clone https://github.com/shuskydump/local_manifests.git -b lineage-24.0 .repo/local_manifests
```
*(or copy `shusky.xml` directly into `.repo/local_manifests/`)*

### 3. Sync Repositories
```bash
repo sync -c --force-sync --optimized-fetch --no-tags --no-clone-bundle --prune --current-branch -j$(nproc --all)
```

---

## Alternative: Clone Script

From the root of your Android build directory:

```bash
# Clone all dependencies on branch lineage-24.0
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/lineage-24.0/clone.sh | bash

# Full history clone for all repositories
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/lineage-24.0/clone.sh | bash -s -- --full
```

---

## Repositories Included

| # | Local Target Path | Repository | Branch | Depth |
|:---:|---|---|:---:|:---:|
| 1 | `device/google/akita` | [`android_device_google_akita`](https://github.com/shuskydump/android_device_google_akita) | `lineage-24.0` | Full |
| 2 | `device/google/shusky` | [`android_device_google_shusky`](https://github.com/shuskydump/android_device_google_shusky) | `lineage-24.0` | Full |
| 3 | `device/google/zuma` | [`android_device_google_zuma`](https://github.com/shuskydump/android_device_google_zuma) | `lineage-24.0` | Full |
| 4 | `device/google/akita-kernels` | [`android_device_google_akita-kernels`](https://github.com/shuskydump/android_device_google_akita-kernels) | `lineage-24.0` | `1` |
| 5 | `device/google/shusky-kernels` | [`android_device_google_shusky-kernels`](https://github.com/shuskydump/android_device_google_shusky-kernels) | `lineage-24.0` | `1` |
| 6 | `vendor/google/akita` | [`proprietary_vendor_google_akita`](https://github.com/shuskydump/proprietary_vendor_google_akita) | `lineage-24.0` | `1` |
| 7 | `vendor/google/husky` | [`proprietary_vendor_google_husky`](https://github.com/shuskydump/proprietary_vendor_google_husky) | `lineage-24.0` | `1` |
| 8 | `vendor/google/shiba` | [`proprietary_vendor_google_shiba`](https://github.com/shuskydump/proprietary_vendor_google_shiba) | `lineage-24.0` | `1` |
