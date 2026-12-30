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

TARGET_BOOT_ANIMATION_RES := 1080

PRODUCT_GMS_CLIENTID_BASE := android-nothing

DEVICE_CODENAME := Tetris

TARGET_UNOFFICIAL_BUILD_ID := ectowyy

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sys_mssi_64_64only_ww_armv82-user 16 BP2A.250605.031.A3 2610281606 release-keys" \
    BuildFingerprint=Nothing/Tetris/Tetris:16/BP2A.250605.031.A3/2610281606:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME) \
    DeviceName=$(DEVICE_CODENAME) \
    SystemDevice=$(DEVICE_CODENAME) \
    SystemName=$(DEVICE_CODENAME)

# Remove this line if you do not wish to sign or use your own keys.
-include vendor/lineage-priv/keys/keys.mk

# Lunaris AOSP Flags
WITH_GMS := false
LUNARIS_BUILD_TYPE := UNOFFICIAL

# Ship BCR
WITH_BCR := true

# Disable blur
TARGET_ENABLE_BLUR := true

# Ship UDFPS icons and animation 
TARGET_CUSTOM_UDFPS := true

# Surface flinger boosting (Smoother scrolling, fewer frame drops but Keeps CPU slightly “awake”)
SURFACE_FLINGER_BOOST := true

# display X reality engine (Do not use in mtk devices)
USE_REALITY_ENGINE := false
