#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/vivo/PD2196

PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery.fstab:recovery/root/system/etc/twrp.fstab \
    $(LOCAL_PATH)/recovery/root/init.recovery.platform.rc:recovery/root/init.recovery.platform.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.qcom.rc:recovery/root/init.recovery.qcom.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.svc.rc:recovery/root/init.recovery.svc.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.usb.rc:recovery/root/init.recovery.usb.rc \
    $(LOCAL_PATH)/recovery/root/system/etc/additional.fstab:recovery/root/system/etc/additional.fstab \
    $(LOCAL_PATH)/recovery/root/system/etc/vintf/manifest.xml:recovery/root/system/etc/vintf/manifest.xml \
    $(LOCAL_PATH)/recovery/root/vendor/etc/gpfspath_oem_config.xml:recovery/root/vendor/etc/gpfspath_oem_config.xml \
    $(LOCAL_PATH)/recovery/root/vendor/etc/vintf/manifest.xml:recovery/root/vendor/etc/vintf/manifest.xml \
    $(LOCAL_PATH)/recovery/root/ueventd.qcom.rc:recovery/root/ueventd.qcom.rc \
    $(LOCAL_PATH)/recovery/root/ueventd.qcom.rc:recovery/root/vendor/ueventd.rc \
    $(LOCAL_PATH)/recovery/root/ueventd.qcom.rc:recovery/root/vendor/etc/ueventd.rc

PRODUCT_PACKAGES += \
    pd2196_gatekeeper_qti \
    pd2196_gatekeeper_impl_qti \
    pd2196_keymaster41_qti \
    pd2196_keymint_qti \
    pd2196_qseecomd \
    pd2196_keymint_ndk_platform \
    pd2196_libdiag \
    pd2196_libdrmfs \
    pd2196_libdmabufheap \
    pd2196_libion \
    pd2196_libkeymasterdeviceutils \
    pd2196_libkeymasterutils \
    pd2196_libqcbor \
    pd2196_libqseecomapi \
    pd2196_libqtikeymaster4 \
    pd2196_libqtikeymint \
    pd2196_libspcom \
    pd2196_libvmmem \
    pd2196_librpmb \
    pd2196_libssd \
    pd2196_libcxx_vendor_compat

