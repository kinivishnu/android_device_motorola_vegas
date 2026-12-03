#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Moto G Power (2026) — vegas / vegas26 / XT2617V
# Layout follows Evolution X MediaTek devices (device_xiaomi_duchamp):
# GKI, boot header v4, init_boot, recovery packed into vendor_boot.
#

DEVICE_PATH := device/motorola/vegas
KERNEL_PATH := $(DEVICE_PATH)-kernel

BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
BUILD_BROKEN_INCORRECT_PARTITION_IMAGES := true

# A/B — no odm, no dedicated recovery partition (stock super layout)
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS := \
    boot \
    dtbo \
    init_boot \
    product \
    system \
    system_dlkm \
    system_ext \
    vbmeta \
    vbmeta_system \
    vendor \
    vendor_boot \
    vendor_dlkm

# Architecture — stock is arm64-only, Cortex-A55 (MT6835)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-2a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := cortex-a55
TARGET_CPU_VARIANT_RUNTIME := cortex-a55
TARGET_SUPPORTS_64_BIT_APPS := true
TARGET_SUPPORTS_32_BIT_APPS := false

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := vegas
TARGET_NO_BOOTLOADER := true

# Display
TARGET_SCREEN_DENSITY := 390

# HIDL / VINTF
DEVICE_MANIFEST_FILE := \
    $(DEVICE_PATH)/vintf/manifest.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.cas@1.2-service-lazy.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.health-service.example.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.neuralnetworks-shim-service-mtk.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.security.keymint-service.trustonic.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.security.secureclock-service.trustonic.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.security.sharedsecret-service.trustonic.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.usb-aidl-service.mediatek.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.usb.gadget-service.mediatek.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.wifi@1.0-service.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.wifi.hostapd.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/android.hardware.wifi.supplicant.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/com.motorola.hardware.display.panel-service.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/com.motorola.hardware.display.touch.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/dms-service.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/face-default_2.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/fdrcontrol_1.2_manifest.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/gnss@2.1-service-mediatek.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/gnss-default.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/lbs_hidl_service@1.0.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/lights-mtk-default.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/manifest_android.hardware.drm-service.widevine.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/manifest_cameraproviderhidl.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/manifest_clientapi.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/manifest_hwcomposer.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/manifest_IMoto_Fingerprint.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/manifest_media_c2_V1_1_atom_only.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/manifest_rcs.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/memtrack-mediatek.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/motorola.hardware.camera.imgtuner.aidl.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/motorola.hardware.haptic.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/motorola.hardware.health.service.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/motorola.hardware.input@1.1-service.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/motorola.hardware.mtk.fm.service.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/motorola.hardware.sensors.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/motorola.hardware.wireless.wlc.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/mtkgnss-batching.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/mtkpower_applist-mtk-default.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/power-mediatek.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/sarwifi-default.xml \
    $(DEVICE_PATH)/configs/vintf/manifest/vibrator-mtk-default.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    hardware/mediatek/vintf/mediatek_framework_compatibility_matrix.xml \
    $(DEVICE_PATH)/configs/framework_compatibility_matrix.xml
DEVICE_MATRIX_FILE := $(DEVICE_PATH)/compatibility_matrix.xml

# Kernel — prebuilt stock GKI 5.15.
# Same load addresses as the Lineage 23.2 tree that booted this model
# (base 0x3fff8000 + offsets). Kernel lands at 0x40000000, ramdisk at 0x66f00000.
BOARD_KERNEL_BASE := 0x3fff8000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x26f08000
BOARD_KERNEL_TAGS_OFFSET := 0x07c88000
BOARD_DTB_OFFSET := 0x07c88000

BOARD_USES_GENERIC_KERNEL_IMAGE := true
BOARD_RAMDISK_USE_LZ4 := true
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_KERNEL_SEPARATED_DTBO := true
BOARD_MOVE_GKI_AVB_KEYS_TO_VENDOR_BOOT := true

BOARD_BOOT_HEADER_VERSION := 4
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_IMAGE_NAME := Image.gz

# Command line from the booting vegas26 Lineage tree, plus the stock vendor_boot log flags.
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2 mem.enable_mglru=1 sysctl.kernel.sched_pelt_multiplier=4 loglevel=4 initcall_debug=0

BOARD_MKBOOTIMG_ARGS := --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --base $(BOARD_KERNEL_BASE)
BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)
BOARD_MKBOOTIMG_INIT_ARGS += --header_version $(BOARD_INIT_BOOT_HEADER_VERSION)

# Do NOT set TARGET_NO_KERNEL_OVERRIDE — that skips lineage kernel.mk's
# copy of TARGET_PREBUILT_KERNEL to $(PRODUCT_OUT)/kernel.
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(KERNEL_PATH)/$(BOARD_KERNEL_IMAGE_NAME)
# Silence the prebuilt-kernel-without-headers warning (GKI Image.gz from stock).
TARGET_PREBUILT_KERNEL_HEADERS := true
BOARD_PREBUILT_DTBIMAGE_DIR := $(KERNEL_PATH)/dtb
BOARD_PREBUILT_DTBOIMAGE := $(KERNEL_PATH)/dtbo.img

# First-stage & vendor_dlkm modules are loaded from the stock lists.
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(wildcard $(KERNEL_PATH)/modules/ramdisk/*.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KERNEL_PATH)/modules/vendor_ramdisk.modules.load))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KERNEL_PATH)/modules/vendor_ramdisk.modules.load.recovery))
BOARD_VENDOR_KERNEL_MODULES := $(wildcard vendor/motorola/vegas/proprietary/vendor_dlkm/lib/modules/*.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KERNEL_PATH)/modules/vendor_dlkm.modules.load))

# Partitions (bytes from the stock dump)
BOARD_FLASH_BLOCK_SIZE := 262144
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_DTBOIMG_PARTITION_SIZE := 8388608
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_SUPER_PARTITION_SIZE := 11475615744

BOARD_SUPER_PARTITION_GROUPS := motorola_dynamic_partitions
BOARD_MOTOROLA_DYNAMIC_PARTITIONS_PARTITION_LIST := product system system_dlkm system_ext vendor vendor_dlkm
# super minus 4 MiB, same reserve the booting vegas26 tree uses
BOARD_MOTOROLA_DYNAMIC_PARTITIONS_SIZE := 11471421440

# Stock logical partitions are EROFS. System/product/system_ext are rebuilt.
TARGET_RO_FILE_SYSTEM_TYPE := erofs
BOARD_EROFS_PCLUSTER_SIZE := 262144
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := $(TARGET_RO_FILE_SYSTEM_TYPE)
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := $(TARGET_RO_FILE_SYSTEM_TYPE)
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := $(TARGET_RO_FILE_SYSTEM_TYPE)
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

BOARD_PRODUCTIMAGE_MINIMAL_PARTITION_RESERVED_SIZE := false
-include vendor/lineage/config/BoardConfigReservedSize.mk

TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm
TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm

BOARD_USES_METADATA_PARTITION := true

# Platform
TARGET_BOARD_PLATFORM := mt6835
BOARD_VENDOR := motorola

# OTA assert
TARGET_OTA_ASSERT_DEVICE := vegas,vegas26

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Recovery lives in vendor_boot
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.mt6835
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# This phone is stock W1WEOS36.48-22-3-3-4-2, patch 2026-04-01.
# The published vegas26 Lineage tree uses 2026-06-01 because it was built on -4-3.
# KeyMint rejects a patch lower than the firmware on the device, so stay at 2026-04-01 here.
BOOT_SECURITY_PATCH := 2026-04-01
VENDOR_SECURITY_PATCH := 2026-04-01

# SELinux
include device/mediatek/sepolicy_vndr/SEPolicy.mk
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private

# Verified Boot — test keys, vbmeta flags 3 (hashtree + verification disabled)
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
BOARD_AVB_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_ALGORITHM := SHA256_RSA2048
BOARD_AVB_BOOT_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_BOOT_ALGORITHM := SHA256_RSA2048
BOARD_AVB_BOOT_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_BOOT_ROLLBACK_INDEX_LOCATION := 3

BOARD_AVB_VBMETA_SYSTEM := system system_ext product
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 2

BOARD_AVB_VBMETA_VENDOR := vendor
BOARD_AVB_VBMETA_VENDOR_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_VENDOR_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_VENDOR_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_VENDOR_ROLLBACK_INDEX_LOCATION := 4

BOARD_AVB_SYSTEM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_SYSTEM_EXT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_PRODUCT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_VENDOR_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_VENDOR_DLKM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_SYSTEM_DLKM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256

# Wi-Fi — MediaTek connac / wmt (same knobs as other EvoX MTK trees)
BOARD_HOSTAPD_DRIVER := NL80211
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
WIFI_DRIVER_FW_PATH_PARAM := "/dev/wmtWifi"
WIFI_DRIVER_FW_PATH_STA := "STA"
WIFI_DRIVER_FW_PATH_AP := "AP"
WIFI_DRIVER_FW_PATH_P2P := "P2P"
WIFI_DRIVER_STATE_CTRL_PARAM := "/dev/wmtWifi"
WIFI_DRIVER_STATE_ON := "1"
WIFI_DRIVER_STATE_OFF := "0"
WIFI_HIDL_UNIFIED_SUPPLICANT_SERVICE_RC_ENTRY := true
WIFI_FEATURE_HOSTAPD_11AX := true
WIFI_FEATURE_SUPPLICANT_11AX := true
WPA_SUPPLICANT_VERSION := VER_0_8_X

# Inherit prebuilt vendor images (v1). extract-files.py replaces this later.
include vendor/motorola/vegas/BoardConfigVendor.mk

TARGET_FS_CONFIG_GEN := $(DEVICE_PATH)/config.fs
