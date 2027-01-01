# pre-1.4.0.1 on macOS 26.7.5

- Kext `com.osy86.Polaris22Fixup` 1.4.0b1, build `pre-1.4.0.1` (Lilu 1.7.3, WhateverGreen 1.7.2), OpenCore 1.0.9, SMBIOS iMac20,1, SIP disabled.
- Hooked `_cs_validate_page` (`hooked cs_validate_page`).
- `AMDRadeonX4000_AMDAccelDevice::getHardwareInfo` patched: real deviceId `0x694c` is spoofed to Ellesmere `0x67DF`.
- `binary patched CAIL_DDI_CAPS_POLARIS22_A0` on AMDRadeonX4000HWLibs.
- `found function to patch` in `dyld_shared_cache_x86_64h.03` (Metal pattern matched).
- RX 570 4 GB, Metal 3, 30-bit display, no panic reports.

Files: [system](system.txt), [GPU](gpu.txt), [kexts](kexts.txt), [dmesg filtered](dmesg-filtered.txt), [kernel log filtered](kernel-log-filtered.txt), [SIP](deep-sip.txt), [dyld cache](deep-dyld-cache.txt), [installed kexts](deep-kext-files.txt).

<details><summary>Italiano</summary>

Tutte le patch (hook `_cs_validate_page`, `getHardwareInfo` 0x694c→0x67DF, CAIL Polaris22, pattern Metal nella dyld shared cache) risultano applicate su macOS 26.7.5; RX 570 4 GB, Metal 3, display a 30 bit, nessun panic.

</details>
