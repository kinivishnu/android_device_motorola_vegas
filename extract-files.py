#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
    lib_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/motorola/vegas',
    'hardware/mediatek',
    'hardware/motorola',
]


def lib_fixup_vendor_suffix(lib: str, partition: str, *args, **kwargs):
    return f'{lib}-{partition}' if partition == 'vendor' else None


lib_fixups: lib_fixups_user_type = {
    **lib_fixups,
    ('vendor.mediatek.hardware.videotelephony-V1-ndk',): lib_fixup_vendor_suffix,
}

blob_fixups: blob_fixups_user_type = {
    (
        'vendor/bin/hw/android.hardware.neuralnetworks-shim-service-mtk',
        'vendor/bin/hw/android.hardware.neuralnetworks-shim-service-mtk-lazy',
        'vendor/bin/hw/android.hardware.usb-aidl-service.mediatekv1.0',
        'vendor/bin/hw/com.motorola.hardware.display.touch-service',
        'vendor/bin/hw/motorola.hardware.health-service',
        'vendor/bin/hw/motorola.hardware.health.storage@1.0-service',
        'vendor/bin/hw/motorola.hardware.wireless.wlc-service',
        'vendor/lib64/mt6835/libneuralnetworks_sl_driver_mtk_prebuilt.so',
        'vendor/lib64/ese_spi_nxp.so',
        'vendor/lib64/ese_spi_nxp_snxxx.so',
        'vendor/lib64/libmotohid.so',
        'vendor/lib64/libnvram.so',
        'vendor/lib64/libstfactory-vendor.so',
        'vendor/lib64/libtflite_mtk.so',
        'vendor/lib64/nfc_nci.nqx.default.hw.so',
        'vendor/lib64/sensors.moto.so',
    ): blob_fixup()
        .add_needed('libbase_shim.so'),
    (
        'vendor/lib64/libBST3DDNS_orlando.so',
        'vendor/lib64/libBSTHDRDETECT_orlando.so',
        'vendor/lib64/libBSTMultiExpoGainHDR_orlando.so',
        'vendor/lib64/libformatter_mtk.so',
        'vendor/lib64/libneuron_runtime_vpp.6.so',
        'vendor/lib64/libnir_neon_driver_ndk.mtk.vndk.so',
        'vendor/lib64/libspeech_enh_lib.so',
    ): blob_fixup()
        .fix_soname(),
    'vendor/bin/hw/android.hardware.security.keymint@2.0-service.trustonic': blob_fixup()
        .add_needed('android.hardware.security.rkp-V3-ndk.so'),
    ('vendor/lib64/libcodec2_mtk_vdec.so', 'vendor/lib64/libcodec2_mtk_venc.so'): blob_fixup()
        .replace_needed('libformatter.so', 'libformatter_mtk.so'),
    (
        'vendor/lib64/libcodec2_vpp_AIMEMC_plugin.so',
        'vendor/lib64/libcodec2_vpp_AISR_plugin.so',
    ): blob_fixup()
        .replace_needed('android.hardware.graphics.common-V3-ndk.so', 'android.hardware.graphics.common-V7-ndk.so')
        .replace_needed('android.hardware.graphics.allocator-V1-ndk.so', 'android.hardware.graphics.allocator-V2-ndk.so'),
    'vendor/lib64/libtpa.so': blob_fixup()
        .replace_needed('android.hardware.security.keymint-V2-ndk.so', 'android.hardware.security.keymint-V4-ndk.so'),
    'vendor/lib64/librilfusion.so': blob_fixup()
        .replace_needed('android.hardware.radio.data-V1-ndk.so', 'android.hardware.radio.data-V2-ndk.so')
        .replace_needed('android.hardware.radio.messaging-V1-ndk.so', 'android.hardware.radio.messaging-V2-ndk.so')
        .replace_needed('android.hardware.radio.modem-V1-ndk.so', 'android.hardware.radio.modem-V2-ndk.so')
        .replace_needed('android.hardware.radio.network-V1-ndk.so', 'android.hardware.radio.network-V2-ndk.so')
        .replace_needed('android.hardware.radio.sim-V1-ndk.so', 'android.hardware.radio.sim-V2-ndk.so')
        .replace_needed('android.hardware.radio.voice-V1-ndk.so', 'android.hardware.radio.voice-V2-ndk.so'),
    (
        'vendor/lib64/hw/hwcomposer.mtk_common.so',
        'vendor/lib64/libdip_postproc.so',
        'vendor/lib64/libmtkcam_mfb.so',
    ): blob_fixup()
        .replace_needed('android.hardware.graphics.common-V3-ndk.so', 'android.hardware.graphics.common-V7-ndk.so'),
    'vendor/bin/hw/android.hardware.audio.service.mediatek': blob_fixup()
        .replace_needed('android.media.audio.common.types-V2-ndk.so', 'android.media.audio.common.types-V5-ndk.so'),
    (
        'vendor/lib64/libbluetooth_audio_session_aidl_mediatek.so',
        'vendor/lib64/vendor.mediatek.hardware.bluetooth.audio-impl.so',
    ): blob_fixup()
        .replace_needed('vendor.mediatek.hardware.bluetooth.audio-V1-ndk.so', 'vendor.mediatek.hardware.bluetooth.audio-V5-ndk.so'),
    'vendor/lib64/vendor.mediatek.hardware.pq_aidl-V1-ndk.so': blob_fixup()
        .replace_needed('android.hardware.graphics.common-V3-ndk.so', 'android.hardware.graphics.common-V7-ndk.so'),
    (
        'vendor/bin/hw/android.hardware.secure_element@1.2-service-mediatek',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.assist-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.atci-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.cap-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.em-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.ims-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.modem-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.mwi-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.network-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.rcs-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.rsu-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.se-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.sim-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.smartratswitch-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.data-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.messaging-V1-ndk.so',
        'vendor/lib64/vendor.mediatek.hardware.mtkradioex.voice-V1-ndk.so',
    ): blob_fixup()
        .replace_needed('android.hardware.radio-V1-ndk.so', 'android.hardware.radio-V2-ndk.so')
        .replace_needed('android.hardware.radio.data-V1-ndk.so', 'android.hardware.radio.data-V2-ndk.so')
        .replace_needed('android.hardware.radio.messaging-V1-ndk.so', 'android.hardware.radio.messaging-V2-ndk.so')
        .replace_needed('android.hardware.radio.modem-V1-ndk.so', 'android.hardware.radio.modem-V2-ndk.so')
        .replace_needed('android.hardware.radio.network-V1-ndk.so', 'android.hardware.radio.network-V2-ndk.so')
        .replace_needed('android.hardware.radio.sim-V1-ndk.so', 'android.hardware.radio.sim-V2-ndk.so')
        .replace_needed('android.hardware.radio.voice-V1-ndk.so', 'android.hardware.radio.voice-V2-ndk.so'),
}

module = ExtractUtilsModule(
    'vegas',
    'motorola',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
    add_firmware_proprietary_file=False,
)

if __name__ == '__main__':
    utils = ExtractUtils.device(module)
    utils.run()
