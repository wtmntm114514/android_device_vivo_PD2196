#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),PD2196)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif

ifeq ($(TARGET_DEVICE),PD2196)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_gatekeeper_qti
LOCAL_MODULE_STEM := android.hardware.gatekeeper@1.0-service-qti
LOCAL_SRC_FILES := recovery/root/vendor/bin/hw/android.hardware.gatekeeper@1.0-service-qti
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/bin/hw
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_gatekeeper_impl_qti
LOCAL_MODULE_STEM := android.hardware.gatekeeper@1.0-impl-qti
LOCAL_SRC_FILES := recovery/root/vendor/lib64/hw/android.hardware.gatekeeper@1.0-impl-qti.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64/hw
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_keymaster41_qti
LOCAL_MODULE_STEM := android.hardware.keymaster@4.1-service-qti
LOCAL_SRC_FILES := recovery/root/vendor/bin/hw/android.hardware.keymaster@4.1-service-qti
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/bin/hw
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_keymint_qti
LOCAL_MODULE_STEM := android.hardware.security.keymint-service-qti
LOCAL_SRC_FILES := recovery/root/vendor/bin/hw/android.hardware.security.keymint-service-qti
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/bin/hw
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_qseecomd
LOCAL_MODULE_STEM := qseecomd
LOCAL_SRC_FILES := recovery/root/vendor/bin/qseecomd
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/bin
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_keymint_ndk_platform
LOCAL_MODULE_STEM := android.hardware.security.keymint-V1-ndk_platform
LOCAL_SRC_FILES := recovery/root/vendor/lib64/android.hardware.security.keymint-V1-ndk_platform.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libdiag
LOCAL_MODULE_STEM := libdiag
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libdiag.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libdrmfs
LOCAL_MODULE_STEM := libdrmfs
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libdrmfs.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libdmabufheap
LOCAL_MODULE_STEM := libdmabufheap
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libdmabufheap.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libion
LOCAL_MODULE_STEM := libion
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libion.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libkeymasterdeviceutils
LOCAL_MODULE_STEM := libkeymasterdeviceutils
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libkeymasterdeviceutils.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libkeymasterutils
LOCAL_MODULE_STEM := libkeymasterutils
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libkeymasterutils.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libqcbor
LOCAL_MODULE_STEM := libqcbor
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libqcbor.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libqseecomapi
LOCAL_MODULE_STEM := libQSEEComAPI
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libQSEEComAPI.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libqtikeymaster4
LOCAL_MODULE_STEM := libqtikeymaster4
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libqtikeymaster4.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libqtikeymint
LOCAL_MODULE_STEM := libqtikeymint
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libqtikeymint.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libspcom
LOCAL_MODULE_STEM := libspcom
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libspcom.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libvmmem
LOCAL_MODULE_STEM := libvmmem
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libvmmem.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libcxx_vendor_compat
LOCAL_MODULE_STEM := libc++
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libc++.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_librpmb
LOCAL_MODULE_STEM := librpmb
LOCAL_SRC_FILES := recovery/root/vendor/lib64/librpmb.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pd2196_libssd
LOCAL_MODULE_STEM := libssd
LOCAL_SRC_FILES := recovery/root/vendor/lib64/libssd.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64
LOCAL_MULTILIB := 64
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libpd2196_recovery_compat
LOCAL_SRC_FILES := recovery/crypto/RecoveryCompat.cpp
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 64
LOCAL_C_INCLUDES := \
    bootable/recovery \
    bootable/recovery/twrpinstall/include \
    system/libziparchive/include
LOCAL_SHARED_LIBRARIES := libbase liblog libziparchive
LOCAL_CPPFLAGS := -std=c++17 -Wall -Wextra -Werror
include $(BUILD_STATIC_LIBRARY)

endif
