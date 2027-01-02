#!/bin/bash
# Collects Polaris22Fixup debug logs into text files on the Desktop.
# dmesg needs sudo (run this script from Terminal).
# Run after booting with -liludbg -wegdbg -polaris22dbg (DEBUG kexts).
# Usage: ./scripts/collect-logs.sh [--deep]
#   --deep  invasive debug: full unfiltered logs, whole ioreg, kext/bundle
#           checks, EFI/OpenCore info. Bigger output, may contain system details.
set -u
deep=0; [ "${1:-}" = "--deep" ] && deep=1
out="$HOME/Desktop/Polaris22Fixup-logs-$(date +%Y%m%d-%H%M%S)"
[ $deep -eq 1 ] && out="$out-DEEP"
mkdir -p "$out"
filter='polaris22|Lilu|WhateverGreen|WEG|AMDMTL|AMDRadeon|AMDSupport|AtiAppleCail|AGDP'

{ sw_vers; uname -a; sysctl -n machdep.cpu.brand_string; nvram boot-args; } > "$out/system.txt" 2>&1
system_profiler SPDisplaysDataType > "$out/gpu.txt" 2>&1
kextstat 2>/dev/null | grep -iE 'lilu|whatevergreen|polaris|AMD|AGDP' > "$out/kexts.txt"
ioreg -l -w0 2>/dev/null | grep -iE 'Polaris22|Lilu|"model"|device-id|revision-id' > "$out/ioreg.txt"
sudo dmesg > "$out/dmesg-full.txt" 2>&1
grep -iE "$filter" "$out/dmesg-full.txt" > "$out/dmesg-filtered.txt"
log show --last boot --predicate 'sender == "kernel"' 2>&1 | grep -iE "$filter" > "$out/kernel-log-filtered.txt"
log show --last boot --predicate 'eventMessage CONTAINS[c] "Metal" OR process == "WindowServer"' 2>&1 | tail -n 3000 > "$out/metal-windowserver.txt"
ls -1t /Library/Logs/DiagnosticReports 2>/dev/null | grep -iE 'panic|kernel' | head -5 > "$out/panic-reports.txt"
# Sleep/wake and display-policy diagnostics (black screen after wake): AGDP, modeset callbacks, power log.
grep -E 'Event:(ModesetCallback|ChangeWakeProbe)|VendorEventHandler' "$out/dmesg-full.txt" | grep -v 'Event:ValidateModeTiming' > "$out/agdp-modeset.txt"
grep -c 'Event:ValidateModeTiming' "$out/dmesg-full.txt" > "$out/agdp-validatemodetiming-count.txt"
# Wake timeline from dmesg: power transitions, display changes, TB/PCIe resume, Polaris22 hooks.
grep -E 'PMRD: (PowerChangeDone|dark wake|DarkWake|System sleep|kIOMessageSystemHasPoweredOn to com.apple.driver.AppleGraphicsDevicePolicy|Added IODisplayWrangler|power clamp removed IODisplayWrangler)|Event:(ModesetCallback|ChangeWakeProbe)|prePCIWake - Waited|AppleThunderbolt.*(fail|error|timeout)|polaris22|Polaris22|Wake reason|PCI configuration|PCIe.*(link|fail|timeout)|IOFramebuffer.*(hotplug|plug)|AMDFramebuffer.*(detect|connect)' "$out/dmesg-full.txt" > "$out/wake-timeline.txt"
pmset -g log 2>&1 | grep -iE 'Sleep|Wake|DarkWake|Display|Kernel Client Acks|Assertions|Notification' | tail -n 600 > "$out/pmset-wake.txt"
{ echo "## pmset -g"; pmset -g; echo; echo "## assertions"; pmset -g assertions; echo; echo "## wake reasons"; pmset -g stats; pmset -g powerstate 2>&1 | grep -iE 'IGPU|PEGP|GFX|AMD|display|Thunder|TBDU|NHI|XHC|XDCI'; } > "$out/pmset-state.txt" 2>&1
{ echo "## IODisplayConnect (monitors seen by macOS)"; ioreg -l -w0 -r -c IODisplayConnect; echo; echo "## displays"; system_profiler SPDisplaysDataType; echo; echo "## thunderbolt"; system_profiler SPThunderboltDataType 2>&1; echo; echo "## WindowServer displays"; ioreg -l -w0 2>/dev/null | grep -iE 'IODisplayEDID"|DisplayProductName|DisplayVendorID|IOFBCurrentPixelClock'; } > "$out/display-state.txt" 2>&1
{ echo "## hit counters/hooks (Polaris22Fixup)"; grep -iE 'polaris22' "$out/dmesg-full.txt" | tail -n 80; echo; echo "## boot vs wake counts"; printf 'ModesetCallback: '; grep -c 'Event:ModesetCallback' "$out/dmesg-full.txt"; printf 'ChangeWakeProbe: '; grep -c 'Event:ChangeWakeProbe' "$out/dmesg-full.txt"; printf 'TB link training failed: '; grep -c 'trained = 0' "$out/dmesg-full.txt"; } > "$out/summary-counters.txt" 2>&1
ioreg -r -c AMDRadeonX4000_AMDGraphicsAccelerator -l -w0 > "$out/accelerator-state.txt" 2>&1
ioreg -l -w0 2>/dev/null | grep -iE 'AMD9500|IOFBDisplay|connector-type|IOFBCurrentPixelClock' > "$out/framebuffer-connectors.txt"

if [ $deep -eq 1 ]; then
  log show --last boot --info --debug > "$out/deep-unified-log-boot.txt" 2>&1
  log show --last boot --info --debug --predicate 'sender == "kernel"' > "$out/deep-kernel-log-boot.txt" 2>&1
  ioreg -l -w0 > "$out/deep-ioreg-full.txt" 2>&1
  ioreg -p IODeviceTree -l -w0 > "$out/deep-ioreg-devicetree.txt" 2>&1
  ioreg -r -c IOPCIDevice -l -w0 > "$out/deep-ioreg-pci.txt" 2>&1
  kextstat > "$out/deep-kextstat-all.txt" 2>&1
  kmutil showloaded --show-kernel-components no > "$out/deep-kmutil-showloaded.txt" 2>&1
  system_profiler SPPCIDataType SPDisplaysDataType SPHardwareDataType SPSoftwareDataType > "$out/deep-profiler.txt" 2>&1
  nvram -p > "$out/deep-nvram.txt" 2>&1
  csrutil status > "$out/deep-sip.txt" 2>&1
  ls -la /Library/Extensions /System/Library/Extensions 2>/dev/null | grep -iE 'lilu|whatever|polaris|AMD' > "$out/deep-kext-files.txt"
  ls -la /private/var/db/dyld/ /System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld/ > "$out/deep-dyld-cache.txt" 2>&1
  ls -1t /Library/Logs/DiagnosticReports "$HOME/Library/Logs/DiagnosticReports" 2>/dev/null | head -30 > "$out/deep-diagnostic-reports.txt"
  cp /Library/Logs/DiagnosticReports/*.panic "$out/" 2>/dev/null
fi

echo "Logs written to $out"
