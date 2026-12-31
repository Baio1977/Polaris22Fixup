Polaris22 Driver Fixup (Italiano)
=================================
Plugin Lilu (KEXT) che corregge problemi grafici noti di Polaris22/VegaM su macOS, da 10.14 a macOS 26 (Tahoe). Versione inglese: [README.md](README.md).

## Versioni

| Canale | Versione | Dove |
|---|---|---|
| Stabile | 1.4.0 (funzionante) | [Releases](https://github.com/Baio1977/Polaris22Fixup/releases) (`V1.4.0`) |
| In sviluppo | nessuna | ramo `dev`, pre-release `pre-<versione>.N` |

<details><summary>Novità della 1.4.0</summary>

* Aggiunto il pattern per macOS 15 (Sequoia) e supporto fino a macOS 26 (Tahoe).
* Richiede Lilu 1.7.2 o successivo.
* Il repository usa uno script di bootstrap al posto del submodule git, con release automatiche via CI.
</details>

<details><summary>Installazione e configurazione</summary>

Serve Lilu 1.7.2 o successivo. Installa il KEXT insieme a Lilu (ad esempio con OpenCore).
</details>

<details><summary>Debug</summary>

Usa le build DEBUG di KEXT e Lilu e avvia con `-liludbg`. Il log mostra `found function to patch` quando la patch viene applicata.
</details>

<details><summary>Hardware supportato</summary>

GPU Polaris22 / Vega M (ad esempio NUC Hades Canyon). macOS da 10.14 a 26.
</details>

<details><summary>Procedura di rilascio</summary>

Lavora su `dev`: ogni push che tocca file dell'app pubblica una pre-release. A test finiti aggiorna il changelog e fai il merge `dev` -> `main` per pubblicare `V<versione>`. Vedi [CONTRIBUTING.md](CONTRIBUTING.md).
</details>

<details><summary>Compilazione dai sorgenti</summary>

```sh
./scripts/bootstrap.sh
xcodebuild -project Polaris22Fixup.xcodeproj -configuration Release CODE_SIGNING_ALLOWED=NO
```
</details>

<details><summary>Crediti</summary>

[osy](https://github.com/osy/Polaris22Fixup) (progetto originale), [Acidanthera](https://github.com/acidanthera) (Lilu, MacKernelSDK). Repository e CI a cura di Baio1977.
</details>
