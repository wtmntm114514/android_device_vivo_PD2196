#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/vivo/PD2196

# Keep normal dependency checks enabled. A recovery without init/recovery is
# unusable even when a permissive build configuration lets packaging complete.

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 := 
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := generic

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a9

# APEX
DEXPREOPT_GENERATE_APEX_IMAGE := true

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := qssi
TARGET_NO_BOOTLOADER := true

# Display
TARGET_SCREEN_DENSITY := 480

# Kernel
BOARD_BOOTIMG_HEADER_VERSION := 2
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_DTB_OFFSET := 0x01f00000
BOARD_KERNEL_CMDLINE := androidboot.hardware=qcom androidboot.memcg=1 androidboot.usbcontroller=a600000.dwc3 video=vfb:640x400,bpp=32,memsize=3072000 product.version=PD2196_A_15.3.15.3.W10 fingerprint.abbr=12/SP2A.220305.013 region_ver=W10 product.solution=QCOM bootconfig
# Bring-up image: retain kernel messages and allow the recovery policy to be permissive.
# Build the eng/userdebug product; production init may ignore androidboot.selinux.
BOARD_KERNEL_CMDLINE += androidboot.selinux=permissive printk.devkmsg=on
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RAMDISK_OFFSET := 0x02000000
BOARD_KERNEL_TAGS_OFFSET := 0x01e00000
BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_KERNEL_IMAGE_NAME := Image
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_KERNEL_SEPARATED_DTBO := true
TARGET_KERNEL_CONFIG := PD2196_defconfig
TARGET_KERNEL_SOURCE := kernel/vivo/PD2196

# Kernel - prebuilt
TARGET_FORCE_PREBUILT_KERNEL := true
ifeq ($(TARGET_FORCE_PREBUILT_KERNEL),true)
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)
BOARD_INCLUDE_DTB_IN_BOOTIMG := 
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img
BOARD_KERNEL_SEPARATED_DTBO := 
endif

# Partitions
BOARD_FLASH_BLOCK_SIZE := 262144 # (BOARD_KERNEL_PAGESIZE * 64)
BOARD_BOOTIMAGE_PARTITION_SIZE := 201326592
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 201326592
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_SYSTEMIMAGE_PARTITION_TYPE := erofs
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := erofs
TARGET_COPY_OUT_VENDOR := vendor
BOARD_SUPER_PARTITION_SIZE := 9126805504 # TODO: Fix hardcoded value
BOARD_SUPER_PARTITION_GROUPS := vivo_dynamic_partitions
BOARD_VIVO_DYNAMIC_PARTITIONS_PARTITION_LIST := system system_ext product vendor_dlkm vendor odm oem vgc
BOARD_VIVO_DYNAMIC_PARTITIONS_SIZE := 9122611200 # TODO: Fix hardcoded value

# Platform
TARGET_BOARD_PLATFORM := qssi

# Recovery
# Android fs_mgr reads recovery.fstab for BCB access; TWRP uses twrp.fstab.
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/android.fstab
# Internal storage is emulated in /data/media. Keep /data mounted after DE setup.
RECOVERY_SDCARD_ON_DATA := true
BOARD_INCLUDE_RECOVERY_DTBO := true
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
# device.mk installs the complete stock /lib/modules tree, including modules.load.recovery,
# modules.dep and modules.softdep, for native first-stage init. Do not regenerate only a
# touch-driver subset through BOARD_RECOVERY_KERNEL_MODULES.

# Match the running Android vendor partition and the existing FBE key.
VENDOR_SECURITY_PATCH := 2025-12-05

# Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 1
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

# Stock recovery advertises these separate system/vendor versions in AVB.
BOARD_AVB_RECOVERY_ADD_HASH_FOOTER_ARGS += \
    --prop com.android.build.system.os_version:15 \
    --prop com.android.build.system.security_patch:2026-05-01 \
    --prop com.android.build.vendor.os_version:12 \
    --prop com.android.build.vendor.security_patch:2025-12-05

# The build system also uses this value for recovery's AVB boot.security_patch.
# The existing metadata key reports BOOT_PATCHLEVEL=20251205 in Android.
PLATFORM_SECURITY_PATCH := 2025-12-05
PLATFORM_VERSION := 12.0.0
# Keep the stock v2 header's February date separate from its December AVB date.
BOARD_RECOVERY_MKBOOTIMG_ARGS = $(BOARD_MKBOOTIMG_ARGS) --os_patch_level 2025-02-01

# TWRP Configuration
TW_DEVICE_VERSION := -originos5-coolapk@wtmntm
TW_INCLUDE_CRYPTO := true
# This branch uses this flag while collecting FBE runtime libraries into recovery.
TW_INCLUDE_CRYPTO_FBE := true
# Recovery supplies its crypto/runtime libraries in the ramdisk. The upstream
# APEX loader seeks a closed fd; avoid loading Android's optional system APEXes.
TW_EXCLUDE_APEX := true
# Stock recovery omits per-boot key generation; keep the compatibility code in this tree.
TARGET_RECOVERY_TWRP_LIB := libpd2196_recovery_compat
# Apply the device-library wrapper through the build's executable extension hook.
define target-executable-hook
$(if $(filter recovery,$(LOCAL_MODULE)),$(eval LOCAL_LDFLAGS += -Wl$(comma)--wrap=_Z34fscrypt_initialize_systemwide_keysv))
endef
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true
TW_THEME := portrait_hdpi
TW_EXTRA_LANGUAGES := true
TW_DEFAULT_LANGUAGE := zh_CN
# Android-12.1 has fixed haptic defaults; disable its haptic callbacks entirely.
TW_NO_HAPTICS := true
# Recovery diagnostics identify zone23 as cpuss-0 (millidegrees Celsius).
# The default zone0 is the unreadable radio "pa" sensor on this stock kernel.
TW_CUSTOM_CPU_TEMP_PATH := /sys/class/thermal/thermal_zone23/temp
# The working fuel gauge is bq_bms. Its power_supply type is Unknown, so use
# the legacy reader with an explicit path instead of Health HAL discovery.
# Keep the legacy flag explicit: android-12.1 checks it before the custom path.
TW_USE_LEGACY_BATTERY_SERVICES := true
TW_CUSTOM_BATTERY_PATH := /sys/class/power_supply/bq_bms
# Use this device's configfs-aware USB supplement instead of legacy android_usb.
# The standard TWRP init.rc still supplies adb/sideload/fastboot and adbd itself.
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true


TARGET_RECOVERY_DEVICE_MODULES += libresetprop

# Product makefiles do not export this relinker input; keep it in BoardConfig.
ifeq ($(TW_INCLUDE_CRYPTO), true)
RECOVERY_LIBRARY_SOURCE_FILES += $(TARGET_OUT_SHARED_LIBRARIES)/libresetprop.so
endif
