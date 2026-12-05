#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/motorola/vegas/device.mk)

# Inherit some common LineageOS / Evolution X stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_vegas
PRODUCT_DEVICE := vegas
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := moto g power - 2026
PRODUCT_SYSTEM_NAME := vegas_og_sys
PRODUCT_SYSTEM_DEVICE := vegas26

PRODUCT_CHARACTERISTICS := default
PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildFingerprint=motorola/vegas_og_sys/vegas26:16/W1WEOS36.48-22-3-3-4-2/36210f-81d7a:user/release-keys \
    DeviceName=vegas26 \
    DeviceProduct=vegas26 \
    SystemDevice=vegas26 \
    SystemName=vegas_og_sys

# Evolution X / LineageOS
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_HAS_UDFPS := false

# Release keys (for Gatekeeper/Keystore/lockscreen passwords)
-include vendor/lineage-priv/keys/keys.mk
