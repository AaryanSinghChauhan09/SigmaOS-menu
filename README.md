# SigmaOS-menu

> Application launcher / menu system for SigmaOS

The SigmaOS application launcher — a POSIX-sh script that indexes
`.desktop` files and presents the app menu (Super-key / panel integration).

## Details

- **Kind:** shell script (`sigmaos-menu`)
- **Language:** POSIX sh (bash-compatible)
- **Maturity:** Stable — unit tests passing
- **License:** GPL-3.0-or-later

## Build & Test

```sh
bash -n sigmaos-menu
./sigmaos-menu --help
./sigmaos-menu --apps        # list indexed applications
```

## Usage

```sh
./sigmaos-menu [--help|--apps|--version]
```

## What's next

Integration testing — see `COMPONENT.toml`.

## See Also

- [SigmaOS-desktop](https://github.com/AaryanSinghChauhan09/SigmaOS-desktop)
- [SigmaOS-shell](https://github.com/AaryanSinghChauhan09/SigmaOS-shell)
