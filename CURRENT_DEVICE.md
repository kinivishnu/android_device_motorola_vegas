# Build target: THIS phone only

| Field | Value |
| --- | --- |
| Product | vegas26 / vegas_og_sys |
| SKU | XT2617V |
| Slot | `_a` |
| Stock build | `W1WEOS36.48-22-3-3-4-2` |
| Fingerprint | `motorola/vegas_og_sys/vegas26:16/W1WEOS36.48-22-3-3-4-2/36210f-81d7a:user/release-keys` |
| Bootloader | `MBM-3.1-vegas_og_vext-5d518d-W1WEOS36.48-22-3-3-4-2-36210f` |
| Vendor security patch | `2026-04-01` |
| Kernel | `5.15.180-android13-8-…` (prebuilt from this dump) |
| Vendor / vendor_dlkm / system_dlkm | prebuilt images from this dump (`dump/*_a.img`) |

Do **not** flash images, vbmeta, or vendor built for stock `-4-3` (patch `2026-06-01`, AVB rollback index 7). That is a different firmware chain.

Lunch: `lineage_vegas-cp2a-userdebug` (or the `cnb` release suffix once synced).
