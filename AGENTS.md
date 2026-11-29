# AGENTS — SigmaOS-omarchy-menu

Application launcher for SigmaOS inspired by Omarchy menu.

Automated agents working on this component must:
- Maintain bash compatibility (POSIX sh where possible).
- Keep all code and documentation SigmaOS-native.
- Follow SOLID, DRY, KISS, YAGNI principles.
- Run `bash -n sigmaos-omarchy-menu` to verify syntax before committing.
- Keep `COMPONENT.toml`, `README.md` (`## See Also`), and `tools-sigmaos.sh` up to date.

## Build & Test

```sh
bash -n sigmaos-omarchy-menu
./sigmaos-omarchy-menu --help
./sigmaos-omarchy-menu --apps
```

## Rules

- GPL-3.0-or-later license.
- No hardcoded secrets — env vars or secret manager only.
- Fail-fast errors; secure defaults.
- Component manifest: `COMPONENT.toml`.
