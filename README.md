# Pixel 8 Series / Tensor G3 (`shusky` / `akita` / `zuma`) - Local Manifest

Local manifests and manual clone commands to set up all device, vendor, and kernel trees needed for Pixel 8 (`akita`), Pixel 8 Pro (`husky`), and Pixel 8a (`shiba`) on Google Tensor G3 (`zuma`).

All repositories are hosted under the [**shuskydump**](https://github.com/shuskydump) organization.

---

## Method 1: Using Repo Tool (Local Manifest)

### 1. Initialize your ROM tree
```bash
repo init -u <ROM_MANIFEST_URL> -b <BRANCH> --git-lfs
```

### 2. Add local manifest
Clone this repository into your ROM source root under `.repo/local_manifests/`:
```bash
git clone https://github.com/shuskydump/local_manifests.git -b 17.0 .repo/local_manifests
```
*(or simply copy `shusky.xml` into `.repo/local_manifests/`)*

### 3. Sync all trees
```bash
repo sync -c --force-sync --optimized-fetch --no-tags --no-clone-bundle --prune --current-branch -j$(nproc --all)
```

---

## Method 2: One-Step Clone Script

From the root of your Android build directory:

```bash
# Full clone
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/17.0/clone.sh | bash

# Or shallow clone (faster download, depth 1)
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/17.0/clone.sh | bash -s -- --shallow
```

---

## Method 3: Manual Clone Commands

You can run these commands manually in the root of your Android ROM source tree:

### Device Trees
```bash
git clone https://github.com/shuskydump/android_device_google_akita.git -b 17.0 device/google/akita
git clone https://github.com/shuskydump/android_device_google_shusky.git -b 17.0 device/google/shusky
git clone https://github.com/shuskydump/android_device_google_zuma.git -b 17.0 device/google/zuma
```

### Device Kernels
```bash
git clone https://github.com/shuskydump/android_device_google_akita-kernels.git -b 17.0 device/google/akita-kernels
git clone https://github.com/shuskydump/android_device_google_shusky-kernels.git -b 17.0 device/google/shusky-kernels
```

### Proprietary Vendor Blobs
```bash
git clone https://github.com/shuskydump/proprietary_vendor_google_akita.git -b lineage-24.0 vendor/google/akita
git clone https://github.com/shuskydump/proprietary_vendor_google_husky.git -b lineage-24.0 vendor/google/husky
git clone https://github.com/shuskydump/proprietary_vendor_google_shiba.git -b lineage-24.0 vendor/google/shiba
```

### Sony Dolby Atmos & UI
```bash
git clone https://github.com/shuskydump/proprietary_vendor_sony_dolby.git -b seventeen vendor/sony/dolby
git clone https://github.com/shuskydump/android_packages_apps_LunarisDolby.git -b seventeen packages/apps/LunarisDolby
```

---

### Single Copy-Paste Block (All 10 Repositories)

```bash
git clone https://github.com/shuskydump/android_device_google_akita.git -b 17.0 device/google/akita && \
git clone https://github.com/shuskydump/android_device_google_shusky.git -b 17.0 device/google/shusky && \
git clone https://github.com/shuskydump/android_device_google_zuma.git -b 17.0 device/google/zuma && \
git clone https://github.com/shuskydump/android_device_google_akita-kernels.git -b 17.0 device/google/akita-kernels && \
git clone https://github.com/shuskydump/android_device_google_shusky-kernels.git -b 17.0 device/google/shusky-kernels && \
git clone https://github.com/shuskydump/proprietary_vendor_google_akita.git -b lineage-24.0 vendor/google/akita && \
git clone https://github.com/shuskydump/proprietary_vendor_google_husky.git -b lineage-24.0 vendor/google/husky && \
git clone https://github.com/shuskydump/proprietary_vendor_google_shiba.git -b lineage-24.0 vendor/google/shiba && \
git clone https://github.com/shuskydump/proprietary_vendor_sony_dolby.git -b seventeen vendor/sony/dolby && \
git clone https://github.com/shuskydump/android_packages_apps_LunarisDolby.git -b seventeen packages/apps/LunarisDolby
```

---

## Repositories Included

| # | Local Target Path | Repository | Branch |
|:---:|---|---|:---:|
| 1 | `device/google/akita` | [`android_device_google_akita`](https://github.com/shuskydump/android_device_google_akita) | `17.0` |
| 2 | `device/google/shusky` | [`android_device_google_shusky`](https://github.com/shuskydump/android_device_google_shusky) | `17.0` |
| 3 | `device/google/zuma` | [`android_device_google_zuma`](https://github.com/shuskydump/android_device_google_zuma) | `17.0` |
| 4 | `device/google/akita-kernels` | [`android_device_google_akita-kernels`](https://github.com/shuskydump/android_device_google_akita-kernels) | `17.0` |
| 5 | `device/google/shusky-kernels` | [`android_device_google_shusky-kernels`](https://github.com/shuskydump/android_device_google_shusky-kernels) | `17.0` |
| 6 | `vendor/google/akita` | [`proprietary_vendor_google_akita`](https://github.com/shuskydump/proprietary_vendor_google_akita) | `lineage-24.0` |
| 7 | `vendor/google/husky` | [`proprietary_vendor_google_husky`](https://github.com/shuskydump/proprietary_vendor_google_husky) | `lineage-24.0` |
| 8 | `vendor/google/shiba` | [`proprietary_vendor_google_shiba`](https://github.com/shuskydump/proprietary_vendor_google_shiba) | `lineage-24.0` |
| 9 | `vendor/sony/dolby` | [`proprietary_vendor_sony_dolby`](https://github.com/shuskydump/proprietary_vendor_sony_dolby) | `seventeen` |
| 10 | `packages/apps/LunarisDolby` | [`android_packages_apps_LunarisDolby`](https://github.com/shuskydump/android_packages_apps_LunarisDolby) | `seventeen` |
