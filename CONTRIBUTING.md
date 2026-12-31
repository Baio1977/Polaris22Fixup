# Contributing

## Branches

- `main`: stable. Receives changes only at the end, once everything is tested.
- `dev`: development. All work commits go here.

## Local build

```sh
./scripts/bootstrap.sh   # downloads MacKernelSDK and Lilu.kext (git-ignored)
xcodebuild -project Polaris22Fixup.xcodeproj -configuration Release CODE_SIGNING_ALLOWED=NO
```

## Release procedure

1. Commit on `dev`. A push touching app files publishes the next pre-release `pre-<version>.N`.
2. Test the pre-release artifacts on real hardware; fix bugs on `dev`.
3. Update `CHANGELOG.md`, then merge `dev` into `main`. CI publishes `V<version>`.
4. Delete obsolete pre-releases (and their tags) and branches.

The version lives only in the Xcode project (`MARKETING_VERSION`, `CURRENT_PROJECT_VERSION`, `MODULE_VERSION`); keep them identical.

<details><summary>Italiano</summary>

Rami: `main` stabile (merge solo a fine lavoro), `dev` per lo sviluppo. Build locale: esegui `./scripts/bootstrap.sh` e poi `xcodebuild`. Rilascio: push su `dev` -> pre-release, test, aggiorna il CHANGELOG, merge su `main` -> release `V<versione>`, poi pulizia.

</details>
