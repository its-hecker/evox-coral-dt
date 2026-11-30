# Device configuration for Google Pixel 4 XL (coral)

This is the `crdroid-dt` branch: the Pixel 4 XL tree adapted for
[crDroid](https://github.com/crdroidandroid/android) 13 (Android 17, manifest
branch `17.0`). It builds the `lineage_coral` product, lunch target
`lineage_coral-cp2a-userdebug`.

Maintainer: **Hecker** ([@its-hecker](https://github.com/its-hecker))

| Basic                   | Spec Sheet                                                                           |
| ----------------------- | ------------------------------------------------------------------------------------ |
| CPU                     | 1x2.84 GHz Kryo 485 Gold Prime, 3x2.42 GHz Kryo 485 Gold, 4x1.78 GHz Kryo 485 Silver |
| Chipset                 | Qualcomm SM8150 Snapdragon 855 (7 nm)                                                |
| GPU                     | Adreno 640                                                                           |
| Memory                  | 6 GB LPDDR4X                                                                         |
| Shipped Android version | 10                                                                                   |
| Storage                 | 64/128 GB UFS 2.1                                                                    |
| Battery                 | 3700 mAh Li-Po, non-removable                                                        |
| Dimensions              | 160.4 x 75.1 x 8.2 mm                                                                |
| Display                 | 6.3" P-OLED, 1440 x 3040, 90 Hz                                                      |
| Rear camera             | 12.2 MP f/1.7 + 16 MP f/2.4 telephoto                                                |
| Front camera            | 8 MP f/2.0, with IR face unlock hardware                                             |
| Released                | October 2019                                                                         |

## Features

The feature set is the one from the Evolution X tree this branch started from:

- **3D Face Unlock** through the stock hardware Face HAL.
  `TARGET_FACE_UNLOCK_SUPPORTED := false` keeps crDroid's camera-based FaceUnlock
  app out of the build. crDroid's `frameworks/base` already carries the HIDL face
  fixes, see `faceunlock/patches/README.md`.
- **Motion Sense** (Oslo plugins): `GoogleOsloSystemUIOverlay` adds them to
  SystemUI's production plugin allowlist, see `motionsense/README.md`.
- **Stock Google Camera 8.7** (`GoogleCameraCoral`) instead of Aperture, see
  `camera/README.md`.
- **Active Edge** through LineageOS `ElmyraService`, **Dolby** from
  `vendor/lunaris/dolby` and the `GoogleParts` device settings app.

## Building

Use the crDroid local manifest, branch `crdroid`:
<https://github.com/its-hecker/evox-coral-localmanifest/tree/crdroid>. It syncs
this tree together with the vendor, kernel, Dolby and ElmyraService repositories
and runs the build helper. The repository names still say `evox`; they are only
names.

## crDroid specifics

- **Product flags** (`lineage_coral.mk`): Evolution X's `EVO_BUILD_TYPE`,
  `TARGET_PROVIDES_FACE_UNLOCK_HAL`, `TARGET_ENABLE_BLUR`, `TARGET_HAS_UDFPS` and
  the hard-coded `WITH_GMS := true` are gone. `android_vendor_crdroid` does not
  reference any of them. `TARGET_FACE_UNLOCK_SUPPORTED` and `PRODUCT_NO_CAMERA`
  are the two flags crDroid does read.
- **GMS** is opt-in. crDroid has no built-in GMS; export `WITH_GMS=true` together
  with a compatible `vendor/partner_gms` checkout to bake it in.
- **Maintainer and device info** live in `crdroid/coral.json`. The local manifest
  copies it to `vendor/crDroidOTA/coral.json`, which crDroid's `createjson.sh`
  reads when it writes the OTA JSON of a build. Add the forum, Telegram, donation
  and GApps links there. `crdroid/coral_changelog.txt` follows crDroid's changelog
  layout.
- **No `crdroid.dependencies`.** crDroid's roomservice reads that file name and
  rejects repositories outside the crdroidandroid, TheMuppets and LineageOS
  organizations (LineageOS only for hardware and sepolicy paths or kernels), so a
  dependency file listing this tree's repositories would abort it. The local
  manifest provides every source repository instead.
- `lineage_flame.mk` now inherits `vendor/lineage` instead of `vendor/infinity`.
  Flame is still not built from this tree.
