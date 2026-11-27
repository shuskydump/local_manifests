# Pixel 8 Series / Tensor G3 (`shusky` / `akita` / `zuma`) - Local Manifest

Local manifests and manual clone commands to set up all device, vendor, and kernel trees needed for Pixel 8 (`shiba`), Pixel 8 Pro (`husky`), and Pixel 8a (`akita`) on Google Tensor G3 (`zuma`).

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
> **Note:** `shusky.xml` includes `clone-depth="1"` by default for all proprietary vendor blobs and device kernel repositories to optimize sync speeds and bandwidth.

---

## Method 2: One-Step Clone Script

From the root of your Android build directory:

```bash
# Default clone (vendor & kernel repos clone with depth 1 by default)
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/17.0/clone.sh | bash

# Full history clone for all repositories
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/17.0/clone.sh | bash -s -- --full

# Custom depth clone for all repositories
curl -sL https://raw.githubusercontent.com/shuskydump/local_manifests/17.0/clone.sh | bash -s -- --depth 1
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

### Device Kernels (Shallow by default)
```bash
git clone --depth=1 https://github.com/shuskydump/android_device_google_akita-kernels.git -b 17.0 device/google/akita-kernels
git clone --depth=1 https://github.com/shuskydump/android_device_google_shusky-kernels.git -b 17.0 device/google/shusky-kernels
```

### Proprietary Vendor Blobs (Shallow by default)
```bash
git clone --depth=1 https://github.com/shuskydump/proprietary_vendor_google_akita.git -b lineage-24.0 vendor/google/akita
git clone --depth=1 https://github.com/shuskydump/proprietary_vendor_google_husky.git -b lineage-24.0 vendor/google/husky
git clone --depth=1 https://github.com/shuskydump/proprietary_vendor_google_shiba.git -b lineage-24.0 vendor/google/shiba
```

---

### Single Copy-Paste Block (All 8 Repositories)

```bash
git clone https://github.com/shuskydump/android_device_google_akita.git -b 17.0 device/google/akita && \
git clone https://github.com/shuskydump/android_device_google_shusky.git -b 17.0 device/google/shusky && \
git clone https://github.com/shuskydump/android_device_google_zuma.git -b 17.0 device/google/zuma && \
git clone --depth=1 https://github.com/shuskydump/android_device_google_akita-kernels.git -b 17.0 device/google/akita-kernels && \
git clone --depth=1 https://github.com/shuskydump/android_device_google_shusky-kernels.git -b 17.0 device/google/shusky-kernels && \
git clone --depth=1 https://github.com/shuskydump/proprietary_vendor_google_akita.git -b lineage-24.0 vendor/google/akita && \
git clone --depth=1 https://github.com/shuskydump/proprietary_vendor_google_husky.git -b lineage-24.0 vendor/google/husky && \
git clone --depth=1 https://github.com/shuskydump/proprietary_vendor_google_shiba.git -b lineage-24.0 vendor/google/shiba
```

---

## Repositories Included

| # | Local Target Path | Repository | Branch | Depth |
|:---:|---|---|:---:|:---:|
| 1 | `device/google/akita` | [`android_device_google_akita`](https://github.com/shuskydump/android_device_google_akita) | `17.0` | Full |
| 2 | `device/google/shusky` | [`android_device_google_shusky`](https://github.com/shuskydump/android_device_google_shusky) | `17.0` | Full |
| 3 | `device/google/zuma` | [`android_device_google_zuma`](https://github.com/shuskydump/android_device_google_zuma) | `17.0` | Full |
| 4 | `device/google/akita-kernels` | [`android_device_google_akita-kernels`](https://github.com/shuskydump/android_device_google_akita-kernels) | `17.0` | `1` |
| 5 | `device/google/shusky-kernels` | [`android_device_google_shusky-kernels`](https://github.com/shuskydump/android_device_google_shusky-kernels) | `17.0` | `1` |
| 6 | `vendor/google/akita` | [`proprietary_vendor_google_akita`](https://github.com/shuskydump/proprietary_vendor_google_akita) | `lineage-24.0` | `1` |
| 7 | `vendor/google/husky` | [`proprietary_vendor_google_husky`](https://github.com/shuskydump/proprietary_vendor_google_husky) | `lineage-24.0` | `1` |
| 8 | `vendor/google/shiba` | [`proprietary_vendor_google_shiba`](https://github.com/shuskydump/proprietary_vendor_google_shiba) | `lineage-24.0` | `1` |
