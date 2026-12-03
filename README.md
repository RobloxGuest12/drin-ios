# DRin for iOS — Rootless Port

Port of **DRin — Durian Package Manager** (v0.3.0) to jailbroken iOS, built with
**Theos** for a **rootless** jailbreak on **iOS 15**, distributed through
**Sileo**.

## Status

Early scaffold / port-in-progress. The Theos package structure, build
configuration and tweak source are in place; the package-management logic that
used to live in the Rust CLI (`apt-get`/`apt-cache` backend, downloader, SHA-256
verification) still needs to be ported into the tweak.

## What's in this repository

```
.
├── Makefile              # Theos package makefile (rootless, iOS 15)
├── control               # deb control file (Sileo-style)
├── .gitignore            # ignores Theos build output (.theos/, packages/, *.deb, ...)
├── LICENSE               # GPL-3.0
├── README.md             # this file
└── tweak/
    ├── Makefile          # tweak sub-make
    ├── Drin.plist        # tweak plist (Filter: com.apple.springboard)
    ├── Drin.h / Drin.m   # ported logic surface (install/remove/search/info)
```

## Building

You do not need a Mac for this — Theos cross-compiles on Linux.

1. Install Theos on Linux (see <https://theos.dev/docs/installation-linux>).
2. Install the iOS 15.6 SDK into Theos' SDK directory
   (e.g. `/home/pixel/theos/sdks/iPhoneOS15.6.sdk`, or point
   `THEOS_PLATFORM_SDK_ROOT` at your local SDK).
3. Build the release package:

```bash
cd ios/Drin
make package FINALPACKAGE=1
```

4. The `.deb` lands in `ios/Drin/packages/`, e.g.
   `com.robloxguest12.drin_0.3.0_iphoneos-arm64.deb`.
   Install with Sileo on the device, or via SSH with Theos (`make install`).

## Requirements on the device

- iOS 15+ device
- Rootless jailbreak (e.g. Taurine / Dopamine-style rootless setup)
- Sileo (or another compatible package manager)

## Port mapping notes

| Ubuntu / DRin (Rust CLI)          | Jailbroken iOS 15 (Theos/Sileo)                        |
| -------------------------------- | -------------------------------------------------------- |
| `apt-get`                        | Sileo repo / tweak install operations                  |
| `apt-cache search` / `show`     | Repository index lookups                               |
| `sudo`                           | Rootless container (`/var/jb`)                         |
| `/var/...` paths                 | `/var/jb/...` via `rootless.h` (`ROOT_PATH_NS`)      |
| Rust async downloader + SHA-256 | `NSURLSession` / checksum handling                    |
| `clap` CLI flags                 | Tweak class API (`Drin` ObjC class)                   |

## Next steps

- Run `make clean` when switching between rootful and rootless builds.
- Implement the package operations in `tweak/Drin.{h,m}`.
- Hook into Sileo / tweak installation flows as appropriate.

## License

This project is licensed under the **GPL-3.0** license.

See the `LICENSE` file for the complete text.
