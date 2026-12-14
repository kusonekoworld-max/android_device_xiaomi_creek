# Platform harus didefinisikan sebelum inherit apapun (QCOM common)
TARGET_BOARD_PLATFORM := bengal

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit the hardware configuration for the actual device
$(call inherit-product, device/xiaomi/creek/device.mk)

# Inherit AOSPA common
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

# Basic identifiers
PRODUCT_NAME              := aospa_creek
PRODUCT_DEVICE            := creek
PRODUCT_MANUFACTURER      := Xiaomi
PRODUCT_BRAND             := Redmi
PRODUCT_MODEL             := Redmi 15 4G

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

WITH_EROFS := true

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="creek-user 16 BP2A.250605.031.A3 OS3.0.302.0.WBOMIXM release-keys" \
    BuildFingerprint=Redmi/creek_global/creek:16/BP2A.250605.031.A3/OS3.0.302.0.WBOMIXM:user/release-keys

# Keep original prebuilt kernel
PRODUCT_COPY_FILES += \
    device/xiaomi/creek-kernel/kernel:kernel

# SOONG_NAMESPACES_COMPAT: Lineage ngisi ini otomatis, AOSPA ga
PRODUCT_SOONG_NAMESPACES += hardware/qcom-caf/sm6225 hardware/qcom-caf/bootctrl
