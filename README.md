# OnePlus 13R Full-screen AOD All Day

A small root module that keeps the full-screen Always-On Display on all day.

## Tested on

- OnePlus 13R (CPH2691)
- ColorOS 17, build `CPH2691_17.0.1.200(EX01)`
- SukiSU Nova

It does nothing on any other model. Other root managers have not been tested.

## Install

1. Download the zip from Releases, or zip `module.prop` and `service.sh` yourself (both at the top level of the zip).
2. In SukiSU Nova, go to Modules, install from storage and pick the zip.
3. Restart and select Full-screen AOD.

Check the log:

```
su -c "cat /data/adb/modules/fullscreen_aod_allday/aod.log"
```

## How it works

After boot, the script sends this to SystemUI, and sends it again if SystemUI restarts:

```
dumpsys activity service com.android.systemui/.keyguard.KeyguardService debug keep_aod_on 1
```

It changes no system files.

## Remove

Disable or uninstall the module and restart.

If the phone bootloops, use safe mode (tap Volume Down several times as soon as the first screen appears), or with ADB root access:

```
adb shell su -c "ksud module disable fullscreen_aod_allday"
```

## Risks

- More battery drain than partial AOD.
- Higher risk of OLED burn-in.
- A system update can remove the debug switch.
- Use at your own risk.

## Credits

The `keep_aod_on` switch was documented by [Astroisback/oneplus-13r-aod](https://github.com/Astroisback/oneplus-13r-aod) and also used by [tianyuwang97/oppo-pad-mini-aod-helper](https://github.com/tianyuwang97/oppo-pad-mini-aod-helper). This module is a separate script that uses the same command.

## Licence

Copyright (C) 2026 Shubhamkr4. Licensed under GPL-3.0-or-later. See `LICENSE`. There is no warranty.
