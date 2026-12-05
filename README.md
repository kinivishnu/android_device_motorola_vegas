# Device configuration for the Motorola Moto G Power (2026)

The Moto G Power (2026) (codenamed _vegas_ / _vegas26_) is a mid-range smartphone from Motorola.

## Device specifications

| Basic | Spec |
|------:|:-----|
| SoC | MediaTek Dimensity 6300 (MT6835) |
| CPU | Cortex-A55 |
| GPU | Mali (stock `ro.hardware.vulkan=mali`) |
| Model | moto g power - 2026 / XT2617V |
| Shipped Android | 16 (`W1WEOS36.48-22-3-3-4-2`), vendor VNDK 33 |
| Kernel | GKI 5.15.180-android13-8, boot header v4 |
| Boot layout | `boot` + `init_boot` + `vendor_boot` + `dtbo` (no recovery partition) |
| Storage | UFS, Virtual A/B, dynamic partitions, EROFS |
| Display | 1080 x 2388, 390 dpi, 30/60/90/120 Hz, center punch-hole. Panel driver `dsi_panel_mot_vdo_txd_nt36672c_1080_2388_dphy_120hz` (Novatek NT36672C). Other panel modules are present for other SKUs. |
| Touch | ILITEK on this unit (`ilitek_v3_mmi` bound). Nova and Focaltech modules are also loaded for other SKUs. |
| RAM / storage | 8 GB / 128 GB |
| Battery | Li-ion, 5168 mAh design capacity |
| Biometrics | FPC fingerprint (`vendor.hw.fps.ident=fpc`), face unlock. No under-display fingerprint. Goodix service is also installed. |
| Sensors | ST LSM6DSO accel/gyro, QST QMC6308 magnetometer, Bosch BMP580 barometer, Sensortek STK3A5X light/proximity, STK6A2X flicker |
| Cameras | 3, Camera HAL 3.6 |
| NFC | NXP (`ro.vendor.hw.nfc=nq`), service `nfc_hal_service` running |
| Radio | Dual SIM + eSIM (slot 1), Tracfone, `XT2617V`, default network 26,26 |
| Haptics | Awinic AW862x |
| Wi-Fi | MediaTek connac (`wlan_drv_gen4m_6835`), `/dev/wmtWifi` present |
| Composer | `hwcomposer-3-1` running, `ro.hardware.hwcomposer=mtk_common` |
| Fstab | Live `/vendor/etc/fstab.mt6835` matches the ramdisk copy. Encryption line is FBE `aes-256-xts` with wrapped keys. |
| Security patch | 2026-04-01 |

## Trees

| Path | Contents |
|------|----------|
| `device/motorola/vegas` | This tree |
| `device/motorola/vegas-kernel` | Prebuilt GKI, DTB, DTBO, module load lists |
| `vendor/motorola/vegas` | Prebuilt `vendor` / `vendor_dlkm` / `system_dlkm` |

`evolution.dependencies` lists the kernel, vendor, `hardware/mediatek`, and `device/mediatek/sepolicy_vndr` repos an Evolution X build expects.

## Building (Evolution X `cnb`)

```bash
source build/envsetup.sh
lunch lineage_vegas-cp2a-userdebug
m evolution
```
