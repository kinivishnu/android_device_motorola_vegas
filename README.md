# Device Tree for Motorola Moto G Power 2026 (`vegas`)

LineageOS 24.0 device configuration for the **Motorola Moto G Power 2026** (`vegas` / `XT2617V`, MediaTek MT6835).

---

## Feature Matrix

| Feature | Status | Notes |
| --- | --- | --- |
| Boot / Recovery | Working | A/B seamless updates, `init_boot` + `vendor_boot` |
| SELinux | Enforcing | Clean policy, no `SELINUX_IGNORE_NEVERALLOWS` |
| Display & Touch | Working | 120Hz |
| Cellular / Data / 5G | Working | 5G, 5G+ / 5G UC / 5G UW indicators |
| Voice / VoLTE / IMS | Working | Patched `ImsService.apk` |
| Wi-Fi | Working | |
| Bluetooth | Working | |
| Audio | Working | |
| Camera | Working | |
| Fingerprint | Working | |
| Sensors | Working | |
| GPS / GNSS | Working | |
| USB / MTP / ADB | Working | |

---

## Device Quirks

1. **4KB-aligned stock vendor blobs**:
   `device.mk` sets `PRODUCT_CHECK_PREBUILT_MAX_PAGE_SIZE := false` because stock vendor ELF binaries/libraries are 4KB-aligned.
2. **US 5G+ / 5G UC / 5G UW indicators**:
   Stock `ImsService.apk` is patched in `vendor/motorola/vegas` for proper US carrier 5G+ / 5G UC / 5G UW icon reporting.
3. **Prebuilt kernel & modules**:
   Kernel image, DTB, and kernel modules are prebuilt from stock in `device/motorola/vegas-kernel`.
4. **Compatibility shims**:
   `libbase_shim` (from `hardware/lineage/compat`) is linked via `extract-files.py` for stock blobs referencing `android::base::Trim(const std::string&)`.

---

## Build Instructions

### 1. Initialize LineageOS 24.0 source
```bash
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
repo sync -c -j$(nproc)
```

### 2. Add local manifest
Create `.repo/local_manifests/vegas.xml`:
```xml
<?xml version="1.0" encoding="UTF-8"?>
<manifest>
  <remote name="kinivishnu" fetch="https://github.com/kinivishnu/" />

  <project path="device/motorola/vegas" name="android_device_motorola_vegas" remote="kinivishnu" revision="lineage-24.0" />
  <project path="device/motorola/vegas-kernel" name="android_device_motorola_vegas-kernel" remote="kinivishnu" revision="lineage-24.0" />
  <project path="vendor/motorola/vegas" name="proprietary_vendor_motorola_vegas" remote="kinivishnu" revision="lineage-24.0" />
</manifest>
```
Then sync:
```bash
repo sync -c -j$(nproc)
```

### 3. Build
```bash
source build/envsetup.sh
breakfast vegas
croot
brunch vegas
```
Output zip will be in `out/target/product/vegas/lineage-24.0-*-UNOFFICIAL-vegas.zip`.
