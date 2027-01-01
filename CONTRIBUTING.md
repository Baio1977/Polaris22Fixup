# Contributing

## Branches

- `main`: official releases only (`V2.0.0`, `V2.1.0`, ...). Receives changes only at the end, once everything is tested.
- `test-dev-V<X.Y>`: the development cycle leading to release `V<X.Y>.0` (e.g. `test-dev-V2.1`). All work commits go here. CI opens the next one (`test-dev-V2.2`) after each release.

## Local build

```sh
./scripts/bootstrap.sh   # downloads MacKernelSDK and Lilu.kext (git-ignored)
xcodebuild -project Polaris22Fixup.xcodeproj -configuration Release CODE_SIGNING_ALLOWED=NO
```

## Release procedure

1. Commit on `test-dev-V<X.Y>`. A push touching app files publishes the next pre-release, counting up from the last release without ever reaching the target: after `V2.0.0` they are `pre-2.0.1`, `pre-2.0.2`, ... while the branch is `test-dev-V2.1`.
2. Test the pre-release artifacts on real hardware; fix bugs on the same branch.
3. Update `CHANGELOG.md`, then merge the branch into `main`. CI publishes `V2.1.0` and opens `test-dev-V2.2`.
4. Delete obsolete pre-releases (and their tags) and the finished branch.

The version lives only in the Xcode project (`MARKETING_VERSION`, `CURRENT_PROJECT_VERSION`, `MODULE_VERSION`); keep them identical. On a test-dev branch it holds the target release version.

<details><summary>Italiano</summary>

Rami: `main` solo release ufficiali (merge solo a fine lavoro); `test-dev-V<X.Y>` è il ciclo di sviluppo che porta alla release `V<X.Y>.0` (es. `test-dev-V2.1`). Build locale: esegui `./scripts/bootstrap.sh` e poi `xcodebuild`. Rilascio: push sul branch -> pre-release (dopo `V2.0.0`: `pre-2.0.1`, `pre-2.0.2`, ... senza mai arrivare a 2.1), test, aggiorna il CHANGELOG, merge su `main` -> release `V2.1.0` e la CI apre `test-dev-V2.2`, poi pulizia.

</details>
