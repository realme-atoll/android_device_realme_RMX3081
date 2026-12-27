#
# Copyright (C) 2021 The Halium Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit common LineageOS product configuration when present.
$(call inherit-product-if-exists, vendor/lineage/config/common.mk)

# Inherit from RMX3081 device
$(call inherit-product, device/realme/RMX3081/device.mk)

# Inherit Halium configuration
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/halium.mk)
$(call inherit-product-if-exists, vendor/halium/config/halium.mk)

# Device identifier
PRODUCT_NAME := halium_RMX3081
PRODUCT_DEVICE := RMX3081
PRODUCT_BRAND := realme
PRODUCT_MODEL := realme 8 Pro
PRODUCT_MANUFACTURER := realme

PRODUCT_SYSTEM_NAME := RMX3081
PRODUCT_SYSTEM_DEVICE := RMX3081

PRODUCT_GMS_CLIENTID_BASE := android-realme

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="RMX3081-user 13 TP1A.220905.001 1686659773229 release-keys"

BUILD_FINGERPRINT := realme/RMX3081/RMX3081:13/TP1A.220905.001/1686659773229:user/release-keys
