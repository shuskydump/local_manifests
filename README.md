# YAAP (Yet Another AOSP Project) - Pixel 8 Series (`shiba` / `husky` / `akita`)

Local manifest, trees bringup, and build guide for **YAAP (Android 15 / seventeen)** on Google Pixel 8 series powered by Google Tensor G3 (`zuma`).

* **YAAP Manifest:** [https://github.com/yaap/manifest](https://github.com/yaap/manifest) (Branch: `seventeen`)
* **Target Repositories:** [shuskydump](https://github.com/shuskydump) (Branch: `seventeen`)

---

## Supported Devices

| Device | Codename | SoC | Product Makefile | Lunch Target |
|---|---|---|---|---|
| **Pixel 8** | `shiba` | Google Tensor G3 (`zuma`) | `device/google/shusky/yaap_shiba.mk` | `yaap_shiba-userdebug` |
| **Pixel 8 Pro** | `husky` | Google Tensor G3 (`zuma`) | `device/google/shusky/yaap_husky.mk` | `yaap_husky-userdebug` |
| **Pixel 8a** | `akita` | Google Tensor G3 (`zuma`) | `device/google/akita/yaap_akita.mk` | `yaap_akita-userdebug` |

---

## Quick Setup & Build Instructions

### 1. Initialize YAAP Source Tree
In your working build directory, initialize the YAAP manifest on branch `seventeen`:
```bash
repo init -u https://github.com/yaap/manifest.git -b seventeen --git-lfs
```

### 2. Add Local Manifest
Clone this repository directly into `.repo/local_manifests/`:
```bash
git clone https://github.com/shuskydump/local_manifests.git -b seventeen .repo/local_manifests
```
*(Alternatively, copy `shusky.xml` into `.repo/local_manifests/shusky.xml`)*

### 3. Sync Source Code
```bash
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags --current-branch
```

### 4. Build YAAP
Set up the build environment and start the build:
```bash
# Setup build environment
source build/envsetup.sh

# Choose your device target:
lunch yaap_shiba-userdebug   # For Pixel 8
# lunch yaap_husky-userdebug # For Pixel 8 Pro
# lunch yaap_akita-userdebug # For Pixel 8a

# Build YAAP
m yaap -j$(nproc --all)
```

---

## Alternative: Standalone Clone Script

If syncing or cloning trees manually outside `repo`:

```bash
# Default clone on branch seventeen
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/seventeen/clone.sh | bash

# Full history clone for all repositories
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/seventeen/clone.sh | bash -s -- --full

# Sync / update all repositories
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/seventeen/update.sh | bash
```

---

## Manual Clone Commands (`seventeen` Branch)

From the root of your YAAP source tree:

```bash
# Device Trees
git clone https://github.com/shuskydump/android_device_google_akita.git -b seventeen device/google/akita && \
git clone https://github.com/shuskydump/android_device_google_shusky.git -b seventeen device/google/shusky && \
git clone https://github.com/shuskydump/android_device_google_zuma.git -b seventeen device/google/zuma && \

# Device Prebuilt Kernels (Shallow)
git clone --depth=1 https://github.com/shuskydump/android_device_google_akita-kernels.git -b 17.0 device/google/akita-kernels && \
git clone --depth=1 https://github.com/shuskydump/android_device_google_shusky-kernels.git -b 17.0 device/google/shusky-kernels && \

# Proprietary Vendor Blobs (Shallow)
git clone --depth=1 https://github.com/shuskydump/proprietary_vendor_google_akita.git -b seventeen vendor/google/akita && \
git clone --depth=1 https://github.com/shuskydump/proprietary_vendor_google_husky.git -b seventeen vendor/google/husky && \
git clone --depth=1 https://github.com/shuskydump/proprietary_vendor_google_shiba.git -b seventeen vendor/google/shiba
```

---

## Repositories Included

| # | Local Target Path | Repository | Branch | Depth |
|:---:|---|---|:---:|:---:|
| 1 | `device/google/akita` | [`android_device_google_akita`](https://github.com/shuskydump/android_device_google_akita) | `seventeen` | Full |
| 2 | `device/google/shusky` | [`android_device_google_shusky`](https://github.com/shuskydump/android_device_google_shusky) | `seventeen` | Full |
| 3 | `device/google/zuma` | [`android_device_google_zuma`](https://github.com/shuskydump/android_device_google_zuma) | `seventeen` | Full |
| 4 | `device/google/akita-kernels` | [`android_device_google_akita-kernels`](https://github.com/shuskydump/android_device_google_akita-kernels) | `17.0` | `1` |
| 5 | `device/google/shusky-kernels` | [`android_device_google_shusky-kernels`](https://github.com/shuskydump/android_device_google_shusky-kernels) | `17.0` | `1` |
| 6 | `vendor/google/akita` | [`proprietary_vendor_google_akita`](https://github.com/shuskydump/proprietary_vendor_google_akita) | `seventeen` | `1` |
| 7 | `vendor/google/husky` | [`proprietary_vendor_google_husky`](https://github.com/shuskydump/proprietary_vendor_google_husky) | `seventeen` | `1` |
| 8 | `vendor/google/shiba` | [`proprietary_vendor_google_shiba`](https://github.com/shuskydump/proprietary_vendor_google_shiba) | `seventeen` | `1` |
