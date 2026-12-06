# Porting notes (delete before release)

Derived from: OrangeFox `device_xiaomi_spes_orangefox` @ fox-12.1,
structure/flags from AERA `android_device_oneplus_infiniti-AERA` @ aera-16.0.

## Verify before the first build (names/values not checked against AERA's recovery sources)
- `aera_spes.mk`, block "Ported 1:1 from the OrangeFox spes tree": every AERA_* name there
  was derived by the OF_/FOX_/TW_ -> AERA_ prefix rule. Remove lines AERA ignores.
- `BoardConfig.mk`: `AERA_FORCE_KEYMASTER_VER`, `AERA_DEFAULT_KEYMASTER_VERSION`,
  `AERA_OVERRIDE_SYSTEM_PROPS`, `AERA_INCLUDE_NTFS_3G` (renamed from TW_*/OF_*).
- `twrp.dependencies`: kernel branch name was copied from the OrangeFox tree.
- `PRODUCT_PACKAGES += qcom_decrypt qcom_decrypt_fbe` + `import /init.recovery.qcom_decrypt.rc`:
  confirm AERA's bootable/recovery still ships these modules; the infiniti tree uses its own
  per-service rc files instead.
- `hardware/qcom-caf/bootctrl` and `vendor/qcom/opensource/commonsys-intf/display` must exist
  in the synced source tree (soong namespaces are imported by Android.bp/device.mk).
- `AERA_MAINTAINER` in aera_spes.mk is a placeholder.

## Intentionally different from infiniti
- No `AERA_AB_DEVICE_WITH_RECOVERY_PARTITION`, `BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE`:
  spes has no recovery partition.
- No `AERA_USE_AIDL_BOOT_CONTROL`: stock vendor only has the HIDL boot 1.x HAL.
- Virtual A/B without compression (`virtual_ab_ota.mk`, not `.../compression.mk`).
- No root-manager modules (`AERA_ENABLE_ROOT_MANAGER`, `AERA_ROOT_MODULE_KERNELS`): kernel 4.19 is not GKI.
- No Wi-Fi/audio/GPU/mobile-data/thermal subsystems: those are SM8850-specific.
