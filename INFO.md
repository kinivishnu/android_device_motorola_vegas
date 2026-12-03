# Custom `vendor.img` Bringup Notes (`vegas` / Moto G Power 2026)

This branch (`custom-vendor-wip`) preserves all work done to build `vendor.img` from source for LineageOS 24.0 (`lineage_vegas-cp2a-userdebug`, Android 17) on Motorola Moto G Power 2026 (`XT2617V`, MT6835).

## Fixes Applied & Verified
1. **Target Slot**: Device slot `b` has invalid bootloader images (`WARNING: Bootloader images on target slot b are not valid!!`). All flashing must target **slot `a`** via `fastbootd`.
2. **Fstab & `ueventd.rc`**: Wired `/vendor/etc/fstab.mt6835`, `fstab.emmc`, and stock `ueventd.rc` into `device.mk` (resolved `init: Could not read default fstab`, `vold`, and `TeeMcDaemon` `/dev/mobicore` errors).
3. **VINTF Manifest**: Added stock `configs/vintf/manifest/*.xml` to `DEVICE_MANIFEST_FILE` in `BoardConfig.mk` (excluding `android.hardware.boot@1.2.xml`, `android.hardware.drm-service.clearkey.xml`, duplicate `bluetooth_audio.xml`, and duplicate `android.hardware.sensors-multihal.xml`), resolving `keymint`, `IBootControl`, and `keystore2` registration.
4. **Init `.rc` & Vendor AIDs**: Copied 17 stock `.rc` files + `fstab.enableswap` to `rootdir/etc/`, added 8 missing vendor AIDs (`5001`–`5121`) to `config.fs`, and fixed service `user root` entries (`host_init_verifier` passed with 0 errors; `/data` mounted cleanly).
5. **`chipinfo` & `hw/` Symlinks**: Added `chipinfo` (`hardware/mediatek`), `android.hardware.graphics.allocator@4.0-service-mediatek_symlink`, and `camerahalserver_symlink` (`Zygote` started).
6. **272 `/vendor/` Symlinks**: Generated `symlinks/Android.bp` and `symlinks.mk` (including `libGLES_mali.so -> mt6835/libGLES_mali.so`, `gatekeeper.trustonic.so`, `gralloc.common.so`, `vulkan.mali.so`).
7. **`vendor.prop`**: Appended 366 stock properties (including `ro.vendor.arm.egl.configs.*`, `ro.hardware.hwcomposer=mtk_common`, `ro.hardware.gralloc=common`, `ro.vendor.rc=/vendor/etc/init/hw/`).
8. **`vendor_dlkm` Kernel Modules**: Copied stock `modules.load` (157 lines) to `device/motorola/vegas-kernel/modules/vendor_dlkm.modules.load`, configured `BOARD_VENDOR_KERNEL_MODULES` and `BOARD_VENDOR_KERNEL_MODULES_LOAD`, and removed duplicate `.ko` `prebuilt_lib` entries from `vendor/motorola/vegas` (`Mali-G57 MC2` initialized cleanly).
9. **`hwcomposer` Shim**: Added `shims/libshim_hwc.cpp` (`SetTaskProfiles` shim) and patched `hwcomposer.mtk_common.so` via `patchelf-0_18 --add-needed libshim_hwc.so` (`hwcomposer.mtk_common.so` loaded cleanly).
10. **Missing Binaries/Configs Restored**: Restored `android.hardware.sensors-service.multihal`, `vendor.mediatek.hardware.mtkpower@1.0-service`, `cgroups.json`, and `task_profiles.json`.
11. **Crash Backtrace Shim**: Added `shims/libshim_pq_bt.cpp` (`SIGSEGV` handler) and patched `vendor.mediatek.hardware.pq_aidl-service` to capture exact crashing PC/LR.

## Remaining Blocker on `custom-vendor-wip`
- `hwcomposer` loops on `[IPqDevice] Can't get PQ service` because `vendor.mediatek.hardware.pq_aidl-service` (`PQServiceAIDLHA`) crashes in `PictureQuality_aidl::threadLoop()`.
- `libshim_pq_bt.so` pinpointed `initDREShareMemory()` (`+0x325e0: ldr w8, [x0, #0x154]`) with `x0 == NULL` (`x22` became `0` after `loadCOLORTable()`).
- Patching `threadLoop()` (`0x29e80`) to return `false` triggered `SharedRefBase` double-ownership `SIGABRT`; patching it to a `sleep(65535)` loop was built and flashed, pending verification.
