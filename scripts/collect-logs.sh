#!/bin/bash
# Collects Polaris22Fixup debug logs into text files on the Desktop.
# dmesg needs sudo (run this script from Terminal).
# Run after booting with -liludbg -wegdbg -polaris22dbg (DEBUG kexts).
set -u
out="$HOME/Desktop/Polaris22Fixup-logs-$(date +%Y%m%d-%H%M%S)"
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

echo "Logs written to $out"
