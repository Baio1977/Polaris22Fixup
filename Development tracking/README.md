# Development tracking

Tracciamento dei test di sviluppo di Polaris22Fixup su NUC8i7HVK (Core i7-8809G, Radeon RX Vega M GH 0x694C).
Ogni giro di test ha un file `TEST-NN-*.md` (copia da [`TEMPLATE.md`](TEMPLATE.md)). Cambiare **una sola variabile per giro**.

## Obiettivo

1. Comportamento identico alla baseline, ma senza `agdpmod=ignore` (oppure con `agdpmod=vit9696`).
2. Risveglio da S3 sempre con `ModesetCallback` sulla porta attiva, senza cambiare cavo/porta.
3. Nessun panic, accelerazione e Metal funzionanti dopo il wake.

## Baseline (TEST-00, kext 2.0.0)

| Voce | Valore |
|---|---|
| macOS | 26.7.5 (25G450), Darwin 25.6.0 |
| SMBIOS | iMac20,1, board-id `Mac-CFF7D910A743CAAF` |
| Kext | Lilu 1.7.4, WhateverGreen 1.7.3, Polaris22Fixup 2.0.0, AppleALC 1.9.9, RestrictEvents 1.1.7 |
| boot-args | `-v keepsyms=1 debug=0x100 -radcodec itlwm_cc=IT -liludbg -wegdbg -polaris22dbg -dbgenhiolog` |
| DeviceProperties | `agdpmod=ignore` |
| Boot | OK, patch applicate (`cs_validate_page`, `getHardwareInfo`, `CAIL_DDI_CAPS_POLARIS22_A0`, dyld cache) |
| GPU | vista come RX 570 (0x67DF), Metal 3 |
| Wake | non testato in modo controllato (wake da `THC XDCI`, dongle USB Logitech) |

## Protocollo di test

1. Riavvio a freddo con boot-args di debug.
2. Attendere 2 minuti a desktop.
3. Sleep da menu Apple > Sospendi, attendere almeno 60 s.
4. Risveglio con un solo tasto / pulsante di accensione (dongle Logitech scollegato).
5. Annotare ora e risultato (schermo OK / nero).
6. `./scripts/collect-logs.sh --deep`, poi salvare i dati chiave nel file del test.

## Matrice test

| ID | Variabile cambiata | Stato | Esito |
|---|---|---|---|
| TEST-00 | baseline, `agdpmod=ignore` | fatto | boot OK, wake da verificare |
| TEST-01 | kext nuova, stesso setup | da fare | |
| TEST-02 | `agdpmod=vit9696` | da fare | |
| TEST-03 | `agdpmod=pikera` | da fare | |
| TEST-04 | nessun `agdpmod` | da fare | |
| TEST-05 | SMBIOS iMacPro1,1 (facoltativo) | da fare | |
| TEST-06 | SMBIOS MacPro7,1 (facoltativo) | da fare | |

## Note aperte

- `collect-logs.sh`: il filtro AGDP va letto da `dmesg-full.txt`, non da `log show`.
- Task AGDP/HPD nativi in kext: servono `nm`/disassemblato di `AppleGraphicsDevicePolicy` e `AMD9500Controller` su Tahoe.
- Anomalie USB note, non legate alla kext: `USBWakeFixup` + `SSDT-USBW` (wake da `THC XDCI`), porta `HS04` in loop di errore.
- In caso di problemi di avvio: EFI di emergenza disponibile.
