#
# SPDX-License-Identifier: Apache-2.0
#
# Docomo SO-05K. Must be set before the common tree reads it.
TARGET_IS_DOCOMO := true

include device/sony/apollo/BoardConfig.mk

# Kernel
TARGET_KERNEL_CONFIG := tama_apollo_dcm_defconfig

# HIDL
DEVICE_MANIFEST_FILE += device/sony/apollo/apollo_dcm/manifest.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += device/sony/apollo/apollo_dcm/framework_compatibility_matrix.xml
