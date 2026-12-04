# SPDX-License-Identifier: GPL-2.0-only
"""Xiaomi SM8750 (sun) multi-device DTB/DTBO definitions."""

_SUN_COMMON_DTB_LIST = [
    # keep sorted
    "sun-tp-v2.dtb",
    "sun-tp.dtb",
    "sun-v2.dtb",
    "sun.dtb",
    "sunp-tp-v2.dtb",
    "sunp-tp.dtb",
    "sunp-v2.dtb",
    "sunp.dtb",
]

_SUN_COMMON_DTBO_LIST = [
    # keep sorted
    "qcom/bt/sun-peach-bt-v8.dtbo",
    "qcom/data/smem-mailbox.dtbo",
    "qcom/data/sun-ipa.dtbo",
    "qcom/dsp/sun/sun-dsp.dtbo",
    "qcom/eva/sun-eva-v2.dtbo",
    "qcom/eva/sun-eva.dtbo",
    "qcom/graphics/gpu/sun-gpu.dtbo",
    "qcom/graphics/gpu/sun-v2-gpu.dtbo",
    "qcom/mm/hw_fence/sun-hw-fence.dtbo",
    "qcom/mmrm/sun/sun-mmrm.dtbo",
    "qcom/synx/synx/sun-synx.dtbo",
    "qcom/video/sun-vidc-v2.dtbo",
    "qcom/video/sun-vidc.dtbo",
]

def _xiaomi_dt_device(
        dtbo_list,
        dtb_list = None,
        excluded_dtbo_list = []):
    dtbs = dtb_list if dtb_list != None else _SUN_COMMON_DTB_LIST
    dtbos = [
        dtbo
        for dtbo in _SUN_COMMON_DTBO_LIST
        if dtbo not in excluded_dtbo_list
    ] + dtbo_list
    if len(dtbos) != len({dtbo: True for dtbo in dtbos}):
        fail("Duplicate DTBO in Xiaomi SM8750 device definition")
    return struct(
        dtb_list = sorted(dtbs),
        dtbo_list = sorted(dtbos),
    )

# Keep devices sorted. Devices other than haotian are pre-registered with their
# upstream MiCode SM8750 base/display/wlan overlay names; add audio/camera
# overlays here once the corresponding device DTS files are imported.
XIAOMI_SM8750_DT_DEVICES = {
    "annibale": _xiaomi_dt_device(
        excluded_dtbo_list = [
            "qcom/bt/sun-peach-bt-v8.dtbo",
        ],
        dtbo_list = [
            # keep sorted
            "annibale-sm8750-overlay.dtbo",
            "qcom/audio/annibale-audio-overlay.dtbo",
            "qcom/audio/xiaomi-sun-audio.dtbo",
            "qcom/bt/sun-kiwi-bt-v8.dtbo",
            "qcom/camera/annibale-sm8750-camera-sensor.dtbo",
            "qcom/camera/xiaomi-sun-camera.dtbo",
            "qcom/display/display/annibale-sde-display-mtp-overlay.dtbo",
            "qcom/wlan/annibale-kiwi-cnss-v8.dtbo",
        ],
    ),
    "bixi": _xiaomi_dt_device(
        dtbo_list = [
            # keep sorted
            "bixi-sm8750-overlay.dtbo",
            "qcom/audio/bixi-audio-overlay.dtbo",
            "qcom/audio/xiaomi-sun-audio.dtbo",
            "qcom/camera/bixi-sm8750-camera-sensor.dtbo",
            "qcom/camera/xiaomi-sun-camera.dtbo",
            "qcom/display/display/bixi-sde-display-mtp-overlay.dtbo",
            "qcom/wlan/bixi-peach-cnss-v8.dtbo",
        ],
    ),
    "dada": _xiaomi_dt_device(
        dtbo_list = [
            # keep sorted
            "dada-sm8750-overlay.dtbo",
            "qcom/audio/dada-audio-overlay.dtbo",
            "qcom/audio/xiaomi-sun-audio.dtbo",
            "qcom/camera/dada-sm8750-camera-sensor.dtbo",
            "qcom/camera/xiaomi-sun-camera.dtbo",
            "qcom/display/display/dada-sde-display-mtp-overlay.dtbo",
            "qcom/wlan/dada-peach-cnss-v8.dtbo",
        ],
    ),
    "haotian": _xiaomi_dt_device(
        dtbo_list = [
            # keep sorted
            "haotian-sm8750-overlay.dtbo",
            "qcom/audio/haotian-audio-overlay.dtbo",
            "qcom/audio/haotian-cs40l26-overlay.dtbo",
            "qcom/audio/xiaomi-sun-audio.dtbo",
            "qcom/camera/haotian-sm8750-camera-sensor.dtbo",
            "qcom/camera/xiaomi-sun-camera.dtbo",
            "qcom/data/haotian-tiantong-overlay.dtbo",
            "qcom/display/display/haotian-sde-display-mtp-overlay.dtbo",
            "qcom/wlan/haotian-peach-cnss-v8.dtbo",
        ],
    ),
    "miro": _xiaomi_dt_device(
        dtbo_list = [
            # keep sorted
            "miro-sm8750-overlay.dtbo",
            "qcom/audio/miro-audio-overlay.dtbo",
            "qcom/audio/xiaomi-sun-audio.dtbo",
            "qcom/camera/miro-sm8750-camera-sensor.dtbo",
            "qcom/camera/xiaomi-sun-camera.dtbo",
            "qcom/display/display/miro-sde-display-mtp-overlay.dtbo",
            "qcom/wlan/miro-peach-cnss-v8.dtbo",
        ],
    ),
    "nirvana": _xiaomi_dt_device(
        dtbo_list = [
            # keep sorted
            "nirvana-sm8750-overlay.dtbo",
            "qcom/display/display/nirvana-sde-display-mtp-overlay.dtbo",
            "qcom/wlan/nirvana-peach-cnss-v8.dtbo",
        ],
    ),
    "piano": _xiaomi_dt_device(
        dtbo_list = [
            # keep sorted
            "piano-sm8750-overlay.dtbo",
            "qcom/audio/piano-audio-overlay.dtbo",
            "qcom/audio/xiaomi-sun-audio.dtbo",
            "qcom/camera/piano-sm8750-camera-sensor.dtbo",
            "qcom/camera/xiaomi-sun-camera.dtbo",
            "qcom/display/display/piano-sde-display-mtp-overlay.dtbo",
            "qcom/wlan/piano-peach-cnss-v8.dtbo",
        ],
    ),
    "warsaw": _xiaomi_dt_device(
        excluded_dtbo_list = [
            "qcom/bt/sun-peach-bt-v8.dtbo",
        ],
        dtbo_list = [
            # keep sorted
            "qcom/audio/warsaw-audio-overlay.dtbo",
            "qcom/audio/xiaomi-sun-audio.dtbo",
            "qcom/bt/sun-kiwi-bt-v8.dtbo",
            "qcom/camera/warsaw-sm8750-camera-sensor.dtbo",
            "qcom/camera/xiaomi-sun-camera.dtbo",
            "qcom/display/display/warsaw/warsaw-sde-display-mtp-overlay.dtbo",
            "qcom/wlan/warsaw-kiwi-cnss-v8.dtbo",
            "warsaw-sm8750-overlay.dtbo",
        ],
    ),
    "xuanyuan": _xiaomi_dt_device(
        dtbo_list = [
            # keep sorted
            "qcom/audio/xuanyuan-audio-overlay.dtbo",
            "qcom/audio/xiaomi-sun-audio.dtbo",
            "qcom/camera/xuanyuan-sm8750-camera-sensor.dtbo",
            "qcom/camera/xuanyuan-sun-camera.dtbo",
            "qcom/display/display/xuanyuan-sde-display-mtp-overlay.dtbo",
            "qcom/wlan/xuanyuan-peach-cnss-v8.dtbo",
            "xuanyuan-sm8750-overlay.dtbo",
        ],
    ),
}

def is_xiaomi_sm8750_device(device):
    return device in XIAOMI_SM8750_DT_DEVICES

def get_xiaomi_dtb_list(device):
    if device not in XIAOMI_SM8750_DT_DEVICES:
        fail("Unknown Xiaomi SM8750 DT device: {}".format(device))
    return list(XIAOMI_SM8750_DT_DEVICES[device].dtb_list)

def get_xiaomi_dtbo_list(device):
    if device not in XIAOMI_SM8750_DT_DEVICES:
        fail("Unknown Xiaomi SM8750 DT device: {}".format(device))
    return list(XIAOMI_SM8750_DT_DEVICES[device].dtbo_list)
