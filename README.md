[![Build](https://github.com/Baio1977/Polaris22Fixup/actions/workflows/build.yml/badge.svg)](https://github.com/Baio1977/Polaris22Fixup/actions/workflows/build.yml)

Polaris22 Driver Fixup
======================
Lilu plugin (KEXT) that fixes known graphics issues with Polaris22/VegaM on macOS. Supported on macOS 10.14 up to macOS 26 (Tahoe). Italian version: [README_IT.md](README_IT.md).

* Framebuffer corruption due to a Metal driver bug ([details](https://osy.gitbook.io/hac-mini-guide/details/metal-driver-fix)).
* On 10.14.5 Beta 2 and newer, boot fails with the accelerator enabled and ends in a black screen.

## Versions

| Channel | Version | Where |
|---|---|---|
| Stable | 2.0.0 (verified on Tahoe 26.7.5) | [Releases](https://github.com/Baio1977/Polaris22Fixup/releases) (`V2.0.0`) |
| In development | 2.1 | `test-dev-V2.1` branch, pre-releases `pre-2.0.N` |

<details><summary>What's new in 2.0.0</summary>

* Aligned with Lilu 1.7.3 / current MacKernelSDK; requires Lilu 1.7.3 or newer.
* Patch behavior unchanged from 1.4.0 (macOS Mojave to 26 Tahoe).
* Build tag embedded in the kext and logged at boot.
* Repository now uses a bootstrap script instead of a git submodule, with automatic CI releases.

See [CHANGELOG.md](CHANGELOG.md).
</details>

<details><summary>Installation and configuration</summary>

* Requires Lilu 1.7.2 or newer.
* Install the KEXT along with Lilu (for example with OpenCore).
</details>

<details><summary>Debugging</summary>

Use the DEBUG build together with the Lilu DEBUG build and boot with `-liludbg -wegdbg -polaris22dbg`. The patch logs `found function to patch` when it is applied.

To collect logs on the Desktop run `./scripts/collect-logs.sh` (or `./scripts/collect-logs.sh --deep` for the invasive mode) from Terminal.

Sanitized reference logs from real hardware are kept in the [`Log debug`](Log%20debug/) folder, e.g. [pre-1.4.0.1 on macOS 26.7.5](Log%20debug/pre-1.4.0.1_macOS-26.7.5/README.md): [kexts](Log%20debug/pre-1.4.0.1_macOS-26.7.5/kexts.txt), [filtered dmesg](Log%20debug/pre-1.4.0.1_macOS-26.7.5/dmesg-filtered.txt), [GPU](Log%20debug/pre-1.4.0.1_macOS-26.7.5/gpu.txt).
</details>

<details><summary>Supported hardware</summary>

Polaris22 / Vega M GPUs (for example Hades Canyon NUC). macOS 10.14 to 26.
</details>

<details><summary>Release procedure</summary>

Work on `test-dev-V<X.Y>` (e.g. `test-dev-V2.1`); every push touching app files publishes a pre-release (`pre-2.0.1`, `pre-2.0.2`, ...). After testing, update the changelog and merge the branch into `main` to publish `V2.1.0`. Details in [CONTRIBUTING.md](CONTRIBUTING.md).
</details>

<details><summary>Building from source</summary>

```sh
./scripts/bootstrap.sh
xcodebuild -project Polaris22Fixup.xcodeproj -configuration Release CODE_SIGNING_ALLOWED=NO
```
</details>

<details><summary>Credits</summary>

* [osy](https://github.com/osy/Polaris22Fixup): original project.
* [Acidanthera](https://github.com/acidanthera): Lilu and MacKernelSDK.
* Repository and CI setup by Baio1977.
</details>

<details><summary>Implementation details</summary>


#### Metal Bug

Userland code injection on 10.14+ is tricky because of various security features designed to prevent malware from taking over system applications. See [this article](https://knight.sc/malware/2019/03/15/code-injection-on-macos.html) for reasons why various older techniques no longer work.

We do not have to worry about permissions because we have kernel access, but finding *when* a particular piece of user code is loaded is tricky. OSX does not page in the code until it is needed, so we cannot hook `mmap` or related functions. Instead we hook `cs_validate_range`. This function is called after the code is paged in, in order to check the code signature. We put our hook after this call so we can modify the code after the signature check passes. The advantage of placing our hook here is that we do not cause needless paging which reduces performance.

In the hook, we check that the file getting paged in is either `AMDMTLBronzeDriver` or the shared cache `dyld_shared_cache_x86_64h` which contains every platform binary on the system. Once that matches, we do a pattern search for the function to patch and fix it.

#### SMU Loading Bug

`Polaris22_UploadSMUFirmwareImageDefault` calls`PECI_IsEarlySAMUInitEnabled` to check if SMU firmware can be loaded directly. `PECI_IsEarlySAMUInitEnabled` looks at bit 0x160 of `CAIL_DDI_CAPS_POLARIS22_A0` which should be 0. But it is 1, leading the firmware to not be loaded. Patching the function to return 0 will fix it.

Before 10.14.5 Beta 2, it worked by chance. `AtiAppleCailServices::isAsicCapEnabled` did not have `CAIL_DDI_CAPS_POLARIS22_A0` and defaulted all bits to 0.

#### Performance

Because we are hooking on a hot piece of code (code signature checking), we need to make sure we are not adversely impacting performance. The two operations we add are a string compare for the path name (as well as potentially needing to generate the path name) as well as finding the pattern to patch (only if the path name matches first).

Although both operations can be costly, we point out that the path name is at most 1024 bytes which is 1/4 of the minimum size of data (4096) that code signature is checked on. In practice, the path is likely much shorter. In terms of the actual pattern search, we note that right before our hook is called, a SHA hash is computed on the same data. This means the data is already local (in cache) and we have already done Θ(n) work (n bytes). We use a O(n) optimized `memmem` implementation from musl for the pattern search.
</details>
