#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: 2024 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'vendor/qcom/opensource/display',
    'device/sony/tama-common',
    'vendor/sony/tama-common',
]

blob_fixups: blob_fixups_user_type = {
    'vendor/lib/libsomc_chokoballpal.so': blob_fixup()
        .binary_regex_replace(b'\x00_Znwj\x00', b'\x00_Zgbj\x00')
        .add_needed('libshim_graphicbuffer.so'),
}  # fmt: skip

module = ExtractUtilsModule(
    'apollo',
    'sony',
    blob_fixups=blob_fixups,
    namespace_imports=namespace_imports,
    check_elf=True,
)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(
        module, 'tama-common', module.vendor
    )
    utils.run()
