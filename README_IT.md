Polaris22 Driver Fixup (Italiano)
=================================
Plugin Lilu (KEXT) che corregge problemi grafici noti di Polaris22/VegaM su macOS, da 10.14 a macOS 26 (Tahoe). Versione inglese: [README.md](README.md).

## Versioni

| Canale | Versione | Dove |
|---|---|---|
| Stabile | 2.1.0 (verificata su Tahoe 26.7.5) | [Releases](https://github.com/Baio1977/Polaris22Fixup/releases) (`V2.1.0`) |
| In sviluppo | 2.2 | ramo `test-dev-V2.2`, pre-release `pre-2.1.N` |

<details><summary>Novità della 2.0.0</summary>

* Allineata a Lilu 1.7.3 / MacKernelSDK attuale; richiede Lilu 1.7.3 o successivo.
* Comportamento delle patch invariato rispetto alla 1.4.0 (da macOS Mojave a 26 Tahoe).
* Tag di build incorporato nella kext e scritto nel log al boot.
* Il repository usa uno script di bootstrap al posto del submodule git, con release automatiche via CI.
</details>

<details><summary>Installazione e configurazione</summary>

Serve Lilu 1.7.2 o successivo. Installa il KEXT insieme a Lilu (ad esempio con OpenCore).
</details>

<details><summary>Debug</summary>

Usa le build DEBUG di KEXT e Lilu e avvia con `-liludbg -wegdbg -polaris22dbg`. Il log mostra `found function to patch` quando la patch viene applicata.

Per salvare i log sulla Scrivania lancia da Terminale `./scripts/collect-logs.sh` (o `./scripts/collect-logs.sh --deep` per la modalità invasiva).

I log di riferimento (ripuliti da dati personali) da hardware reale sono nella cartella [`Log debug`](Log%20debug/), ad esempio [pre-1.4.0.1 su macOS 26.7.5](Log%20debug/pre-1.4.0.1_macOS-26.7.5/README.md): [kext](Log%20debug/pre-1.4.0.1_macOS-26.7.5/kexts.txt), [dmesg filtrato](Log%20debug/pre-1.4.0.1_macOS-26.7.5/dmesg-filtered.txt), [GPU](Log%20debug/pre-1.4.0.1_macOS-26.7.5/gpu.txt).
</details>

<details><summary>Hardware supportato</summary>

GPU Polaris22 / Vega M (ad esempio NUC Hades Canyon). macOS da 10.14 a 26.
</details>

<details><summary>Procedura di rilascio</summary>

Lavora su `test-dev-V<X.Y>` (es. `test-dev-V2.1`): ogni push che tocca file dell'app pubblica una pre-release (`pre-2.0.1`, `pre-2.0.2`, ...). A test finiti aggiorna il changelog e fai il merge del ramo su `main` per pubblicare `V2.1.0`. Vedi [CONTRIBUTING.md](CONTRIBUTING.md).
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
