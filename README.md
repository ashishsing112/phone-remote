# Phone Remote

An Android app that turns a phone into a remote for an Android TV projector. It connects to the projector over Wi-Fi debugging (adb, port 5555) and sends HID keyboard, mouse and remote-control input: touchpad, D-pad, Back, Home, volume, media keys, typing and a power button.

The original source was lost, so this repo holds the app decompiled with [apktool](https://apktool.org/) (smali code in `decoded/`). Version 3.5 adds the power button (HID consumer usage `0x30`, icon 10 in `Look.smali`).

## Build

Needs `apktool` and the Android SDK build tools (35.0.0).

```bash
KEYSTORE_PASS=... ./build.sh
```

The signing key (`phone-remote.keystore`) is kept out of the repo. Sign with the same key every time so new builds install as updates.

## Use

1. On the projector, turn on network (Wi-Fi) debugging.
2. In the app, enter the projector's IP address and tap **Connect**.
3. Accept the "Allow debugging?" prompt on the projector the first time.
