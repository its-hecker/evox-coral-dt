#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
# DerpFest Android 17 product adaptation for Google Pixel 4 XL (coral)
#
# Use the stock IR/3D face HAL instead of a ROM-provided camera FaceUnlock.
TARGET_FACE_UNLOCK_SUPPORTED := false
TARGET_PROVIDES_FACE_UNLOCK_HAL := true
DERPFEST_BUILD_TYPE := Community
WITH_GMS := true

# The stock Google Camera payload replaces the ROM's default camera app.
PRODUCT_NO_CAMERA := true

# Build mainline modules from source and ignore apex contributions.
PRODUCT_BUILD_IGNORE_APEX_CONTRIBUTION_CONTENTS := true
PRODUCT_MODULE_BUILD_FROM_SOURCE := true

# Inherit common Lineage/DerpFest phone configuration.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Oslo's SystemUI allowlist is a static overlay and must be included in the
# compile-time SystemUI resources. Keep it ahead of ROM product overlays.
PRODUCT_PACKAGE_OVERLAYS := device/google/coral/overlay-oslo $(PRODUCT_PACKAGE_OVERLAYS)

# DEBUG ONLY: let a userdebug build expose unauthenticated ADB while booting,
# so a boot-logo hang can be debugged without using the on-device RSA prompt.
# Never add this override to eng or user/release builds.
ifeq ($(TARGET_BUILD_VARIANT),userdebug)
PRODUCT_SYSTEM_PROPERTIES += \
    ro.adb.secure=0 \
    persist.sys.usb.config=adb
endif

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_system.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/handheld_system_ext.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/telephony_system_ext.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_product.mk)

PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := false
TARGET_SUPPORTS_OMX_SERVICE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/handheld_vendor.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/telephony_vendor.mk)

include device/google/coral/coral/device.mk

# Device identity; product name remains lineage_coral for the shared device tree.
PRODUCT_BRAND := google
PRODUCT_DEVICE := coral
PRODUCT_MANUFACTURER := Google
PRODUCT_MODEL := Pixel 4 XL
PRODUCT_NAME := lineage_coral

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="coral-user 13 TP1A.221005.002.B2 9382335 release-keys" \
    BuildFingerprint=google/coral/coral:13/TP1A.221005.002.B2/9382335:user/release-keys \
    DeviceProduct=coral

$(call inherit-product, vendor/google/coral/coral-vendor.mk)
$(call inherit-product, device/google/coral/camera/camera.mk)
