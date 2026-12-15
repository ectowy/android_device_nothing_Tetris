#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

TARGET_AVB_DISABLE_DM_VERITY := true

# Inherit from Tetris device
$(call inherit-product, device/nothing/Tetris/device.mk)

# Inherit common LineageOS configuration.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_Tetris
PRODUCT_DEVICE := Tetris
PRODUCT_BRAND := Nothing
PRODUCT_MANUFACTURER := Nothing
PRODUCT_MODEL := A015

PRODUCT_GMS_CLIENTID_BASE := android-nothing

DEVICE_CODENAME := Tetris

TARGET_UNOFFICIAL_BUILD_ID := ZULH_SHAH

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sys_mssi_64_64only_ww_armv82-user 16 BP2A.250605.031.A3 2610281606 release-keys" \
    BuildFingerprint=Nothing/Tetris/Tetris:16/BP2A.250605.031.A3/2610281606:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME) \
    DeviceName=$(DEVICE_CODENAME) \
    SystemDevice=$(DEVICE_CODENAME) \
    SystemName=$(DEVICE_CODENAME)

# Lunaris AOSP Flags
WITH_GMS := true

LUNARIS_BUILD_TYPE := UNOFFICIAL

# Ship BCR
WITH_BCR := true

# Enable optimized dexopt tuning (default false, Recomended for highend devices)
TARGET_OPTIMIZED_DEXOPT := true

# Disable Gphotos
TARGET_USE_GPHOTOS := false

# Disable blur
TARGET_ENABLE_BLUR := true

# Ship UDFPS icons and animation 
TARGET_CUSTOM_UDFPS := true

# Surface flinger boosting (Smoother scrolling, fewer frame drops but Keeps CPU slightly “awake”)
SURFACE_FLINGER_BOOST := true

# display X reality engine (Do not use in mtk devices)
USE_REALITY_ENGINE := false 

# advance color
USE_ADVANCED_DISPLAY_COLOR := true

# Use aosp telephony
WITH_GMS_COMMS_SUITE := false

# Drop pixel launcher
WITH_PIXEL_LAUNCHER := true

# Build google maps
TARGET_USE_MAPS := true

# Build google files
TARGET_USE_FILES := true

TARGET_BOOT_ANIMATION_RES := 1080
