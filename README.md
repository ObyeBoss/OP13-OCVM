<div align="center">

![OCVM Banner](https://i.imgur.com/tUaCZAh.jpeg)

# OCVM | OnePlus 13 Camera Mod
### *Camera processing overhaul mod for OnePlus 13*

[![Release](https://img.shields.io/github/v/release/ObyeBoss/OP13-OCVM?style=for-the-badge&color=blue)](https://github.com/ObyeBoss/OP13-OCVM/releases)
[![Device](https://img.shields.io/badge/Device-OnePlus%2013-red?style=for-the-badge)](https://www.oneplus.com)
[![Android](https://img.shields.io/badge/OS-ColorOS17-green?style=for-the-badge)](https://github.com/ObyeBoss/OP13-OCVM)
[![Root](https://img.shields.io/badge/Root-Magisk%20%7C%20KernelSU%20%7C%20APatch-orange?style=for-the-badge)](https://github.com/ObyeBoss/OP13-OCVM)
[![Telegram](https://img.shields.io/badge/Community-Telegram%20Group-2CA5E0?style=for-the-badge&logo=telegram)](https://t.me/ucvm_gcam/24733)

</div>

---

## ✨ Mod Overview & Key Changes

### 📷 Sensors Tweaks
* **1x / 3x**: Enabled sum binning, disabled IQ registers and low power mode, and applied custom per-channel noise models
* **Custom 14bit 16x (ratio16) DCG mode for third-party camera apps**

### 📚 Processong Patches
* **Sensor Drivers & Gain Ceiling**: Raised the analog gain ceiling to **64x** in `1x`/`3x` sensor drivers
* **Encoding & Quality**: Applied zero-compression patches for JPEG, HEIC, and UltraHDR output, alongside increased H.265 video bitrate patches
* **Oppo Custom Processing Pipelines**:
  * Replaced the hardcoded 21-entry ISO table with a continuous **78-entry ISO ladder** (26 granular 1/3-EV stops from `ISO 50` to `12,800`) across `0.6x`/`1x`/`3x` sensors, using handpicked per-ISO values to prevent over-denoising
  * Disabled sharpening and reworked denoising across various algorithm pipelines
  * Lowered edge variance thresholds and retweaked guided filter radiuses across processing pipelines to preserve fine micro-textures during alignment and denoising stages
* **Find X9 Ultra Blobs**: Added Find X9 Ultra Hasselblad tone, multispectral sensor, and upscaler blobs
* **Dolby Vision *(Experimental)***: Bypassed the power-saving throttle on scene luminance analysis (which previously reused stale metadata across intermediate frames) and forced high-quality shader processing

### 🎨 Qcom Spectra ISP Tuning
**Full rear-camera ISP tuning overhaul, covering `0.6x`/`1x`/`3x`/`6x`**
* **Sharpening, Upscaling & Artifacts**: Disabled edge sharpening, artificial bilinear/bicubic upscaling, edge contrast enhancement, fake noise injection, and spatial dithering across photo and video. Calibrated demosaicing to eliminate color moiré, enabled directional BPC for edge-aware PDAF recovery, and enabled global Chromatic Aberration Correction (CAC) to suppress purple/cyan fringing
* **Denoising & Multi-Frame Fusion**:
  * Disabled Qualcomm NRM over-smoothing to stop watercolor smearing and preserve fine texture
  * Reworked multi-stage denoising (`ABF`/`HNR`/`ANR`/`LENR`/`CS`/`TF`) for photo (calibrated ISO ladder preserving micro-contrast), progressive video (bypassed temporal filtering to eliminate rolling-shutter wobble and disabled LENR bilateral smoothing), and DCG video (dedicated branch preventing over-smoothing)
  * Tuned RGB Bayer HDR fusion and ML-ISP multi-frame stacking (real-time motion-blur frame rejection, deeper burst accumulation, and fixed MRC fallback halos)
  * Stabilized low-light Video Hardware Acceleration (`EVA`) to reduce shadow boiling/crawling and 4K60 micro-stutter, and enabled `VIULL` (Video Ultra Low Light) across all sensors
* **Color, White Balance & Tintless**:
  * Ported Find X9 Ultra Color Correction matrices (rescaled toward identity to prevent noise amplification) with green-row crosstalk calibration, highlight-safe 4K60 Dolby Vision CC, boosted fixed-point precision, and fixed broken `3x`/`6x` video color matrices
  * Enabled 2D-LUT / TDL Hue modulation with Find X9 Ultra skin-tone and highlight hue partitions, hardware AI skin/sky modulation, and fixed Main 4K60 hue sector duplication
  * Migrated snapshot White Balance from TFE to OFE across all (`0.6x`/`1x`/`3x`) sensors to eliminate green tinting and preserve highlight headroom
  * Activated intensity-tapered R/B thresholds and low-light noise coring in Tintless to reduce corner color-shading shifts, and disabled OFE UV Gamma S-curve overrides and SW ACB for cleaner, unskewed chroma
* **Tone Mapping (`GTM` / `LTM` / `TMC` / `Gamma`)**:
  * Linearized raw Bayer OFE GTM/LTM to Find X9 Ultra passthrough behavior to prevent pre-demosaic channel distortion and protect highlight color volume
  * Reworked post-demosaic IPE LTM/GTM (Find X9 Ultra & Xiaomi 17 Ultra tuning) to eliminate artificial contrast pumping, shadow lifting, facial halos, and red-to-yellow hue shifts, with High-Max Anchor highlight compression
  * Reworked TMC and video gamma curves (including linearized 4K60 and Dolby Vision curves) for smooth, filmic highlight roll-off without inter-frame histogram pumping
* **3A, Hardware Stats & Stabilization (`AEC` / `AF` / `EIS` / `OIS`)**:
  * Upgraded AWB/Bayer hardware stats (12x grid resolution, 16-bit Bayer grid, saturated stats handling, Find X9 Ultra HDR Stats Merger) and enabled cross-camera AWB/AEC sync with zero-delay lens handover
  * Activated the 13-channel spectral sensor photodiode in AFD and widened telephoto anti-flicker detection to eliminate indoor LED PWM banding
  * Reworked AEC & AECX arbitration: aligned handheld exposure curves, extended 30fps low-light shutter floor, clamped 60fps shutter for fluid motion, removed broken `1x` video shutter/gain clamps, enabled ALS frame-0 seeding and warm-start capping, accelerated video AE adaptation, and extended negative EV compensation
  * Overhauled PDAF/MLPD, synchronized IMU/OIS frequencies, boosted EIS warp mesh precision, corrected SOF parameters for all rear lenses, and disabled iFOVC focus breathing compensation

### 🎯 Oppo Custom (AWB / AF / AEC) 3A Pipeline
**Fully reworked pipeline with best practices, backported from oppo flagships**
* Updated the analog gain ceiling to **64x** to match the `1x`/`3x` sensor driver patches
* **Auto Exposure Control (AEC)**:
  * Ported Find X9 Ultra LSP shadow floors and high-key logarithmic tone mapping, alongside Find X10 Pro Max exposure metering curves with smoother transition damping and balanced highlight/shadow dynamic range
  * Recalibrated multi-cam handover statistics to eliminate exposure snapping on lens switches, rebalanced HDR tone synthesis for highlight preservation, and balanced center-weighted metering with edge falloff compensation
  * Smoothed convergence damping and lux filtering to stop exposure hunting and abrupt gain steps, optimized `50Hz`/`60Hz` anti-flicker hold, raised digital gain headroom, synchronized dual-gain thresholds to prevent ISO-boundary luminance pops, and added custom exposure index step tables for smooth manual sliders
* **Auto White Balance (AWB)**:
  * Restored 10-mode AWB decoupling
  * Enabled instantaneous Brightness Value temporal tracking to eliminate sun-to-shade AWB lag, dual-tier Duv clamping to remove magenta/green casts, and extended natural CCT illumination ceilings
  * Lowered skin-tone confidence gating for portrait accuracy, enabled Pro mode AWB bypass for raw fidelity, and tuned Food/Flash modes to warm CCT bounds
* **Autofocus & PDAF (AF)**:
  * Backported Find X10 Pro Max PDAF assist parameters and responsive CAF stepping curves
  * Added 5-point parabola contrast peak interpolation, tighter micro-contrast lock tolerances, lowered spatial contrast noise floor for fine textures, and a steep center-weighted spatial grid
  * Tuned dual-tier PDAF confidence gating, weighted multi-depth cluster arbitration and foreground contrast damping (preventing focus hijacking), backlit/sun scene thresholds, and extreme low-light multi-window PDAF

### 📱 Reworked Camera Configuration
* **Flagship Algo Triggers (Find X8/X9 Ultra & Find X10 Pro Max)**:
  * **Daytime Turbo HDR Overhaul**: Lux-aware split pipelines - bright scenes (`lux >= 200`) boost bursts up to 8-9 frames (with 6 pre-collect/ZSL frames) for better motion handling and shadow SNR, while lower light (`< 200`) keeps a fast 6-7 frame shutter response
  * **Unclamped Highlight Recovery**: Replaced constrained EV bracketing with unconstrained calculation for deep highlight preservation under harsh lighting
  * **Dynamic ADRC, MFSR & Stacking**: Added multi-tier ISO/exposure frame tables (6-9 frame deep stacking under ADRC contrast bracketing), raised frame counts across various algorithms, and ported Find X10 Pro Max underexposure frame logic
  * **50MP AI High-Pixel MFSR**: Activated 3-frame super-resolution raw stacking under controlled Lux and DRC gain thresholds
  * **Hasselblad Tone**: Expanded Hasselblad tone decision logic across all main capture modes
* **Unlocked Oppo-Gated UI & Menus**
* **Overhauled HAL & OIS configs**

---

## 📦 Requirements & Installation

### System Requirements
* **Device**: OnePlus 13 (`GLO CPH2653` tested)
* **Supported ROMs**: 
  * ColorOS 17 | Target tested firmware: `17.0.0.102`
    > OOS/COS 16 users can still run module - you need to either remove /vendor folder from the installed module at *data/adb/modules/xy1_um8s_op13_ocvm*, or replace the */vendor/lib64/hw* blobs from previously working OCVM build (v85.13). **Note that last supported OOS16 was 16.0.1.201**.
* **Supported Root Managers**:
  * [KernelSU (Next/SukiSu/Etc)](https://github.com/tiann/KernelSU)
  * [APatch](https://github.com/bmax121/APatch)
  * [Magisk v27.0+](https://github.com/topjohnwu/Magisk)

---

## 🎥 14-bit 16x (Ratio 16) DCG Mode Usage

***MotionCam** as an example:*
1. Select the **main (`1x`)** sensor and set the format to **`4096x3072` `RAW_SENSOR`**
2. Scroll down, enable the **Custom Vendor Overrides** switch, select **Add Tag**, and fill in the following fields:
   * **Vendor Key**: `com.oplus.engineercamera.agingtest.mode.select`
   * **Type**: `request u8`
   * **Tag Value**: `43`

> [!NOTE]
> * If you opened the **stock camera** before MotionCam, MotionCam may fail to set the stream
> * **Ratio 16** means unity gain does not start at ISO 100 - set the **minimum ISO to `1600`** 
> * Any value below 1600 will produce pink highlights

---

## ⚠️ Notices & Known Issues

> [!IMPORTANT] 
> MODULE DOESN'T MOUNT /ODM PARTITION ON MAGISK !
> You'll have to figure out custom bind/overlay on your own

> [!IMPORTANT]
> **Module automatically clears the stock Camera app data upon installation!**
> After flashing and rebooting, you will need to re-configure your in-app camera settings (watermark, grid lines, storage preferences, etc.)

> [!WARNING]
> **Known Issues**:
> * Setting **OIS-only** in Pro Video mode dead-hangs the camera
> * **O-Log** in Pro Video mode currently have no effect
> * Some unlocked app settings may have no effect or cause a camera dead-hang - clearing Camera app data in ROM settings will make the camera work again

---

## 🤝 Community & Support

* 💬 **Telegram Support Group**: [UCVM / OCVM Discussion & Support](https://t.me/ucvm_gcam/24733)
* 🐛 **Issue Tracker**: [GitHub Issues](https://github.com/ObyeBoss/OP13-OCVM/issues)

---

</div>