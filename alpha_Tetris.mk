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
$(call inherit-product, vendor/alpha/config/common_full_phone.mk)

PRODUCT_NAME := alpha_Tetris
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

# Copy and paste the script from `readme-inline.md` inside your ROM folder to fix the build.

#Alphadroid Flags
ALPHA_BUILD_TYPE := Unofficial
ALPHA_MAINTAINER := ectowyy
TARGET_HAS_UDFPS := true
TARGET_SUPPORTS_BLUR := true
TARGET_BUILD_PACKAGE := 1
TARGET_EXCLUDES_AUDIOFX := true

-include vendor/lineage-priv/keys/keys.mk

# Remove this line if you do not wish to sign or use your own keys.
-include vendor/lineage-priv/keys/keys.mk
