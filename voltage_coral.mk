#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
# VoltageOS build flags
# The stock IR 3D face HAL replaces Voltage's camera-based FaceUnlock package.
# (vendor/voltage/config/common.mk only adds FaceUnlock when this is true.)
TARGET_FACE_UNLOCK_SUPPORTED := false
TARGET_ENABLE_BLUR := true
TARGET_BOOT_ANIMATION_RES := 1440
# GoogleCameraCoral replaces Voltage's default Aperture app.
PRODUCT_NO_CAMERA := true
# Voltage's BoardConfigReservedSize.mk skips the large product-partition reserve
# when WITH_GMS is true. This tree ships Google blobs (camera, parts, wallpapers),
# so keep it set. It does not add GApps by itself.
WITH_GMS := true
# VOLTAGE_BUILD_TYPE defaults to UNOFFICIAL in vendor/voltage/config/version.mk.

# Build mainline modules from source and ignore apex contributions
PRODUCT_BUILD_IGNORE_APEX_CONTRIBUTION_CONTENTS := true
PRODUCT_MODULE_BUILD_FROM_SOURCE := true

# Inherit some common VoltageOS stuff.
$(call inherit-product, vendor/voltage/config/common_full_phone.mk)

#
# All components inherited here go to system image
#
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_system.mk)

# Enable mainline checking
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := false

#
# All components inherited here go to system_ext image
#
$(call inherit-product, $(SRC_TARGET_DIR)/product/handheld_system_ext.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/telephony_system_ext.mk)

#
# All components inherited here go to product image
#
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_product.mk)

#
# All components inherited here go to vendor image
#
# TODO(b/136525499): move *_vendor.mk into the vendor makefile later
TARGET_SUPPORTS_OMX_SERVICE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/handheld_vendor.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/telephony_vendor.mk)

include device/google/coral/coral/device.mk

# Device identifier. This must come after all inclusions
PRODUCT_BRAND := google
PRODUCT_DEVICE := coral
PRODUCT_MANUFACTURER := Google
PRODUCT_MODEL := Pixel 4 XL
PRODUCT_NAME := voltage_coral

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="coral-user 13 TP1A.221005.002.B2 9382335 release-keys" \
    BuildFingerprint=google/coral/coral:13/TP1A.221005.002.B2/9382335:user/release-keys \
    DeviceProduct=coral

$(call inherit-product, vendor/google/coral/coral-vendor.mk)

# Stock Google Camera 8.7 for coral, tested and promoted to stable.
$(call inherit-product, device/google/coral/camera/camera.mk)

# -----------------------------------------------------------------------------
# Test builds only (userdebug/eng): ADB on at boot with no RSA authorisation, so
# a build that hangs at the boot logo can still be reached with adb.
# VoltageOS (vendor/voltage/config/common.mk) forces ro.adb.secure=1 on every
# non-eng variant via PRODUCT_SYSTEM_DEFAULT_PROPERTIES. init reads
# /product/etc/build.prop after /system, so the values below win.
# Release (user) builds skip this block: nothing to revert before a release.
# -----------------------------------------------------------------------------
ifneq ($(TARGET_BUILD_VARIANT),user)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.adb.secure=0 \
    persist.sys.usb.config=adb
endif
