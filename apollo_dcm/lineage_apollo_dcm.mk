#
# SPDX-License-Identifier: Apache-2.0
#
# Docomo SO-05K: smaller system partition, Sony CXD224x FeliCa NFC, 1seg tuner.
# A separate PRODUCT_DEVICE makes recovery refuse this package on H8314 and
# H8324, and theirs on the SO-05K.
TARGET_IS_DOCOMO := true

$(call inherit-product, device/sony/apollo/lineage_apollo.mk)

PRODUCT_NAME := lineage_apollo_dcm
PRODUCT_DEVICE := apollo_dcm

# NFC
NFC_BLOBS := vendor/sony/tama-common/proprietary
PRODUCT_PACKAGES += \
    android.hardware.nfc@1.1-service.cxd22xx \
    android.hardware.nfc@1.1.vendor

# /product/etc is searched before the PN553 file in /vendor/etc.
PRODUCT_COPY_FILES += \
    $(NFC_BLOBS)/system/etc/libnfc-nci.conf:$(TARGET_COPY_OUT_PRODUCT)/etc/libnfc-nci.conf \
    $(NFC_BLOBS)/vendor/etc/init/android.hardware.nfc@1.1-service.cxd22xx.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/android.hardware.nfc@1.1-service.cxd22xx.rc \
    $(NFC_BLOBS)/vendor/etc/libnfc-cxd-224x02010010.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-cxd-224x02010010.conf \
    $(NFC_BLOBS)/vendor/etc/libnfc-cxd-224x02310011.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-cxd-224x02310011.conf \
    $(NFC_BLOBS)/vendor/etc/libnfc-cxd22xx.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-cxd22xx.conf \
    $(NFC_BLOBS)/vendor/etc/nfc_settings.conf:$(TARGET_COPY_OUT_VENDOR)/etc/nfc_settings.conf
