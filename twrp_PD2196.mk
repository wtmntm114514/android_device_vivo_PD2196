# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from PD2196 device
$(call inherit-product, device/vivo/PD2196/device.mk)

PRODUCT_DEVICE := PD2196
PRODUCT_NAME := twrp_PD2196
PRODUCT_BRAND := vivo
PRODUCT_MODEL := V2196A
PRODUCT_MANUFACTURER := vivo

PRODUCT_GMS_CLIENTID_BASE := android-vivo

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="qssi-user 15 AP3A.240905.015.A2 compiler260506170100 release-keys" \
    PLATFORM_VERSION=15 \
    PLATFORM_VERSION_LAST_STABLE=15 \
    PLATFORM_SDK_VERSION=35 \
    PLATFORM_SECURITY_PATCH=2026-05-01

BUILD_FINGERPRINT := vivo/PD2196/PD2196:15/AP3A.240905.015.A2/compiler260506170100:user/release-keys

PRODUCT_PROPERTY_OVERRIDES += \
    ro.crypto.volume.filenames_mode=aes-256-cts

