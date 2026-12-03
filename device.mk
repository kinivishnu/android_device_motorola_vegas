#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/motorola/vegas

# Enable project quotas and casefolding for emulated storage without sdcardfs
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Enforce generic ramdisk allow list
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)

# Dalvik — 8 GB RAM, stock heap 512m
$(call inherit-product, frameworks/native/build/phone-xhdpi-6144-dalvik-heap.mk)

# Dynamic partitions (super)
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Virtual A/B with vendor ramdisk. EvoX GMS builds use compressed snapshots.
ifeq ($(WITH_GMS),true)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/vabc_features.mk)
PRODUCT_VIRTUAL_AB_COMPRESSION_METHOD := lz4
PRODUCT_VENDOR_PROPERTIES += ro.virtual_ab.compression.threads=true
else
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)
endif

# Boot HAL lives in the vendor APEX; the bare .default binary is installable:false.
PRODUCT_PACKAGES += \
    com.android.hardware.boot \
    android.hardware.boot-service.default_recovery

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=$(TARGET_RO_FILE_SYSTEM_TYPE) \
    POSTINSTALL_OPTIONAL_system=true

PRODUCT_PACKAGES += \
    otapreopt_script \
    update_engine \
    update_engine_sideload \
    update_verifier \
    checkpoint_gc

# MediaTek preloader symlinks used from recovery / fastbootd
PRODUCT_PACKAGES += \
    create_pl_dev \
    create_pl_dev.recovery

PRODUCT_PACKAGES += \
    linker.vendor_ramdisk \
    e2fsck.vendor_ramdisk \
    fsck.f2fs.vendor_ramdisk \
    resize2fs.vendor_ramdisk \
    tune2fs.vendor_ramdisk

# AAPT — 1080p class, stock density 390
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Boot animation — dumpsys display: 1080x2388 @ 120 Hz, density 390
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 2388

# Fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd

# Clearkey is a system HAL. Health, fingerprint, vendor NFC HAL, and audio stay in
# the prebuilt -4-2 vendor image (motorola.hardware.health, FPC/Goodix, NXP SN220).
# Prebuilt vendor is VNDK 33 and uses HIDL HALs.
PRODUCT_EXTRA_VNDK_VERSIONS := 33
PRODUCT_HIDL_ENABLED := true
PRODUCT_PACKAGES += \
    android.hardware.drm-service.clearkey \
    android.hidl.allocator@1.0-service \
    android.hidl.memory@1.0-impl \
    hwservicemanager

# Camera aux/CFA & NFC init for vegas26
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    camera.disable_zsl_mode=1 \
    persist.vendor.camera.expose.aux=1 \
    ro.camera.cfa.packagelist=org.lineageos.aperture \
    vendor.camera.aux.packagelist=org.lineageos.aperture,net.sourceforge.opencamera,com.google.android.GoogleCamera \
    vendor.camera.aux.packagelist2=org.codeaurora.snapcam,com.android.camera,com.android.settings

# Framework NFC stack for this unit (ro.vendor.hw.nfc=nq, NXP SN220).
# Do not PRODUCT_COPY_FILES into TARGET_COPY_OUT_VENDOR while the vendor image is prebuilt.
PRODUCT_PACKAGES += \
    com.android.nfc_extras \
    Tag \
    NfcOverlayVegas26 \
    init.vegas_nfc.rc

# eSIM (OpenEUICC for non-GApps + MotoEuicc / EuiccPolicy for GApps), MediaTek IMS & Moto features
$(call inherit-product, hardware/mediatek/frameworks/mediatek-frameworks.mk)

PRODUCT_PACKAGES += \
    ImsService \
    MtkGbaService \
    moto-telephony \
    OpenEUICC \
    MotoEuicc \
    MotoActions

# Overlays
PRODUCT_PACKAGES += \
    ApertureResVegas \
    CarrierConfigResVegas \
    FrameworksResVegas \
    OpenEuiccResVegas \
    SystemUIResVegas \
    TelephonyResVegas

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.nfc.hce.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.nfc.hce.xml \
    frameworks/native/data/etc/android.hardware.nfc.hcef.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.nfc.hcef.xml \
    frameworks/native/data/etc/android.hardware.nfc.uicc.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.nfc.uicc.xml \
    frameworks/native/data/etc/android.hardware.nfc.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.nfc.xml \
    $(DEVICE_PATH)/configs/permissions/unavail.android.hardware.telephony.euicc.mep.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/unavail.android.hardware.telephony.euicc.mep.xml

# FPC/Goodix idc+keylayout under configs/ (from this -4-2 phone / Lineage tree).
# Already inside prebuilt vendor.img; product copies keep extract-files ready.
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/idc/uinput-fpc.idc:$(TARGET_COPY_OUT_PRODUCT)/usr/idc/uinput-fpc.idc \
    $(DEVICE_PATH)/configs/idc/uinput-goodix.idc:$(TARGET_COPY_OUT_PRODUCT)/usr/idc/uinput-goodix.idc \
    $(DEVICE_PATH)/configs/keylayout/uinput-fpc.kl:$(TARGET_COPY_OUT_PRODUCT)/usr/keylayout/uinput-fpc.kl \
    $(DEVICE_PATH)/configs/keylayout/uinput_nav.kl:$(TARGET_COPY_OUT_PRODUCT)/usr/keylayout/uinput_nav.kl

# Init helpers from the booting vegas26 Lineage tree. Android.bp marks them
# vendor=true; they install once BOARD_PREBUILT_VENDORIMAGE is dropped.
PRODUCT_PACKAGES += \
    chipinfo \
    libshim_hwc \
    libshim_pq_bt \
    android.hardware.graphics.allocator@4.0-service-mediatek_symlink \
    camerahalserver_symlink \
    init.mmi.overlay.rc \
    init.oem.fingerprint.sh

# Fstab & ueventd & init
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/rootdir/etc/ueventd.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.rc \
    $(DEVICE_PATH)/rootdir/etc/cgroups.json:$(TARGET_COPY_OUT_VENDOR)/etc/cgroups.json \
    $(DEVICE_PATH)/rootdir/etc/task_profiles.json:$(TARGET_COPY_OUT_VENDOR)/etc/task_profiles.json \
    $(DEVICE_PATH)/rootdir/etc/fstab.enableswap:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.enableswap \
    $(DEVICE_PATH)/rootdir/etc/fstab.mt6835:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.mt6835 \
    $(DEVICE_PATH)/rootdir/etc/fstab.mt6835:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.emmc \
    $(DEVICE_PATH)/rootdir/etc/fstab.mt6835:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.mt6835 \
    $(DEVICE_PATH)/rootdir/etc/fstab.mt6835:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.emmc \
    $(DEVICE_PATH)/rootdir/etc/fstab.mt6835:$(TARGET_COPY_OUT_RECOVERY)/root/first_stage_ramdisk/fstab.mt6835 \
    $(DEVICE_PATH)/rootdir/init.recovery.mt6835.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt6835.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/apanic.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/apanic.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.aee.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.aee.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.cgroup.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.cgroup.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.connectivity.common.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.connectivity.common.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.connectivity.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.connectivity.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init_connectivity.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init_connectivity.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.mmi.backup.trustlet.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.mmi.backup.trustlet.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.mmi.chipset.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.mmi.chipset.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.mmi.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.mmi.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.mmi.tcmd.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.mmi.tcmd.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.mmi.usb.configfs.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.mmi.usb.configfs.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.modem.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.modem.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.mt6835.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.mt6835.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.mt6835.usb.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.mt6835.usb.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.mtkgki.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.mtkgki.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.project.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.project.rc \
    $(DEVICE_PATH)/rootdir/etc/init/hw/init.sensor_2_0.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.sensor_2_0.rc

# Touch panel firmware for recovery ramdisk (before /vendor is mounted)
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/recovery/firmware/ILITEK_FW_77600:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/ILITEK_FW_77600 \
    $(DEVICE_PATH)/recovery/firmware/ILITEK_FW_7807:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/ILITEK_FW_7807 \
    $(DEVICE_PATH)/recovery/firmware/ILITEK_FW_Orlando_77600:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/ILITEK_FW_Orlando_77600 \
    $(DEVICE_PATH)/recovery/firmware/focaltech_ts_fw_txd_ft8725.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/focaltech_ts_fw_txd_ft8725.bin \
    $(DEVICE_PATH)/recovery/firmware/novatek_ts_fw.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/novatek_ts_fw.bin

# Overlays are declared above with PRODUCT_PACKAGES

PRODUCT_SHIPPING_API_LEVEL := 36
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false
PRODUCT_CHECK_PREBUILT_MAX_PAGE_SIZE := false
PRODUCT_CHARACTERISTICS := nosdcard

PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH) \
    hardware/mediatek \
    hardware/motorola

# Proprietary vendor & symlinks
$(call inherit-product, $(DEVICE_PATH)/symlinks.mk)
$(call inherit-product, vendor/motorola/vegas/vegas-vendor.mk)
