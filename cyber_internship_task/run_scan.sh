#!/bin/bash
# Safe scan script for local network reconnaissance.
# USAGE: sudo ./run_scan.sh
# This script auto-detects your default interface and CIDR and runs Nmap scans, saving outputs in ./outputs

set -euo pipefail

OUTDIR="./outputs"
mkdir -p "$OUTDIR"

# detect default interface
IFACE=$(ip route show default | awk '{print $5; exit}')
if [ -z "$IFACE" ]; then
  echo "Could not detect default interface. Please set IFACE variable manually."
  exit 1
fi

CIDR=$(ip -4 -o addr show dev "$IFACE" | awk '{print $4; exit}')
if [ -z "$CIDR" ]; then
  echo "Could not detect CIDR for interface $IFACE. Please set CIDR variable manually."
  exit 1
fi

echo "Detected interface: $IFACE"
echo "Detected CIDR: $CIDR"

# calculate network address (simple method using ipcalc if available)
if command -v ipcalc >/dev/null 2>&1; then
  NET=$(ipcalc -n "$CIDR" | awk -F= '/Network/ {print $2}')
else
  # fallback: replace host part with .0 for /24 only — safer to run with ipcalc installed
  PREFIX=$(echo "$CIDR" | cut -d'/' -f2)
  if [ "$PREFIX" == "24" ]; then
    NET=$(echo "$CIDR" | cut -d'/' -f1 | awk -F. '{print $1"."$2"."$3".0"}')
  else
    echo "ipcalc not installed and CIDR is not /24. Please install ipcalc or set NET manually."
    exit 1
  fi
fi

echo "Network to scan: ${NET}/${CIDR##*/}"

# Perform quick SYN scan (top ports)
echo "Running quick SYN scan (-sS -T4 -oN)..."
sudo nmap -sS -T4 -oN "$OUTDIR/quick_scan.nmap" "$NET/24"

# Perform deeper scan (all ports + service/version + OS detection)
echo "Running deep scan (-p- -sS -sV -O -T4 -oA)..."
sudo nmap -p- -sS -sV -O -T4 -oA "$OUTDIR/scan_results" "$NET/24"

echo "Scans complete. Outputs in $OUTDIR"
echo "Remember to replace sample files in the repository with these outputs before submitting."
