# AERA Recovery Project device tree for Redmi Note 11 / Redmi Note 11 NFC

Device codenames: `spes`, `spesn`

Platform: Qualcomm SM6225 Snapdragon 680 (`bengal`), Adreno 610
Partition layout: virtual A/B, dynamic partitions, boot header v3, no separate
recovery partition (AERA lives in `boot`, `BOARD_USES_RECOVERY_AS_BOOT`)

This tree is the AERA port of the OrangeFox `device_xiaomi_spes_orangefox`
(`fox-12.1`) tree. History and authorship of the original tree are preserved
upstream; keep it when importing this into the AERA organisation.

## Hardware support (inherited from the OrangeFox tree, re-verify on AERA)

- Display and touch
- File-based encryption (FBE v2, metadata encryption, wrapped keys, Keymaster 4.1)
- A/B flashing, backup/restore, ADB, MTP, and fastbootd
- Haptics

The proprietary libraries under `recovery/root/vendor` were extracted from the
stock spes firmware. Do not reuse them on another platform.

## Build

```sh
cd ~/android/AERA_16.0
git clone -b aera-16.0 \
  git@github.com:AERA-Recovery/android_device_xiaomi_spes-AERA.git \
  device/xiaomi/spes
# kernel source, see twrp.dependencies
git clone -b <branch> https://github.com/muralivijay/kernel_xiaomi_spes kernel/xiaomi/spes
source build/envsetup.sh
lunch twrp_spes-bp2a-eng
mka adbd bootimage
```

Because recovery is part of `boot`, the artefact is `boot.img` (and
`vendor_boot.img` where applicable) under `out/target/product/spes/`.
