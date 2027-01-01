# Changelog

## Unreleased (test-dev-V2.1)

- Kext-load handler matches AMDRadeonX4000 / HWLibs by load index (no log spam), clears route errors; `getHardwareInfo` log is debug-only. Patch behavior unchanged.
- `scripts/collect-logs.sh` also collects AGDP/modeset kernel log lines, `pmset` sleep/wake log and framebuffer/connector state (for black-screen-after-wake analysis).
- New release flow: development branches `test-dev-V<X.Y>`, pre-releases `pre-2.0.N` counting up from the last release, and CI opens the next cycle branch after each release.
- Unified README/CONTRIBUTING documentation for the new flow.

<details><summary>Italiano</summary>

- Nuovo flusso di rilascio: branch di sviluppo `test-dev-V<X.Y>`, pre-release `pre-2.0.N` che contano dall'ultima release, e la CI apre il ciclo successivo dopo ogni release.
- README/CONTRIBUTING aggiornati al nuovo flusso.

</details>

## 2.0.0 (stable)

- Supports macOS Mojave up to macOS 26 (Tahoe); verified on Tahoe 26.7.5 with Lilu 1.7.3 / WhateverGreen 1.7.2 / OpenCore 1.0.9.
- Major bump: requires Lilu 1.7.3 or newer (1.4.0 accepted 1.7.2).

- Standardized against Lilu 1.7.3 / current MacKernelSDK: `_cs_validate_*` hooks now use `RouteRequest` + `routeMultipleLong` (the deprecated `routeFunctionLong` is gone), as WhateverGreen does.
- Minimum Lilu raised to 1.7.3; `CURRENT_PROJECT_VERSION` now follows `MODULE_VERSION`.
- Removed C99 designators and an unused variable; fixed a broken `getHardwareInfo` debug log.
- Each build now embeds its release tag (e.g. `pre-1.4.0.3`): logged at boot (`version X, build Y`) and shown in the kext `CFBundleGetInfoString`. Local builds report `local`.
- Pre-release kexts carry a kext-valid beta version in `Info.plist` (`pre-1.4.0.3` → `1.4.0b3`, which sorts below the final `1.4.0`); official releases use the plain version.
- Patch patterns and behavior are unchanged from 1.4.0.

<details><summary>Italiano</summary>

- Supporta da macOS Mojave a macOS 26 (Tahoe); verificata su Tahoe 26.7.5 con Lilu 1.7.3 / WhateverGreen 1.7.2 / OpenCore 1.0.9.
- Salto di versione major: richiede Lilu 1.7.3 o successivo (la 1.4.0 accettava la 1.7.2).
- Standardizzato su Lilu 1.7.3 / MacKernelSDK attuale: gli hook `_cs_validate_*` usano `RouteRequest` + `routeMultipleLong` (rimosso `routeFunctionLong` deprecato), come WhateverGreen.
- Lilu minimo portato a 1.7.3; `CURRENT_PROJECT_VERSION` segue `MODULE_VERSION`.
- Rimossi designatori C99 e una variabile inutilizzata; corretto il log debug di `getHardwareInfo`.
- Ogni build incorpora il proprio tag di release (es. `pre-1.4.0.3`): scritto nel log al boot (`version X, build Y`) e in `CFBundleGetInfoString`. Le build locali riportano `local`.
- Le kext delle pre-release hanno in `Info.plist` una versione beta valida per i kext (`pre-1.4.0.3` → `1.4.0b3`, inferiore alla finale `1.4.0`); le release ufficiali usano la versione piena.
- Pattern e comportamento invariati rispetto alla 1.4.0.

</details>

## 1.4.0 (stable, known working)

- Added the macOS 15 (Sequoia) Metal driver pattern.
- Extended the supported range up to macOS 26 (Tahoe).
- Minimum Lilu raised to 1.7.2.
- MacKernelSDK and Lilu are downloaded by `scripts/bootstrap.sh` instead of using a git submodule.
- New CI: pre-releases `pre-<version>.N` from `dev`, official releases `V<version>` from `main`.

<details><summary>Italiano</summary>

- Aggiunto il pattern del driver Metal per macOS 15 (Sequoia).
- Esteso il supporto fino a macOS 26 (Tahoe).
- Lilu minimo portato a 1.7.2.
- MacKernelSDK e Lilu sono scaricati da `scripts/bootstrap.sh` invece del submodule git.
- Nuova CI: pre-release `pre-<versione>.N` da `dev`, release ufficiali `V<versione>` da `main`.

</details>
