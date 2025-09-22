# Task Report — Scan Your Local Network for Open Ports

**Scope:** Local network reconnaissance on devices owned by me / allowed devices only.
**Date:** REPLACE_WITH_DATE
**Host used for scan:** REPLACE_WITH_HOSTNAME_OR_IP
**CIDR scanned:** REPLACE_WITH_CIDR (e.g., 192.168.1.0/24)

## Methodology
1. Detected local interface and CIDR using: `ip route show default` and `ip -4 -o addr show dev <iface>`.
2. Performed Nmap TCP SYN scans and service/version detection.
3. Saved outputs in text and XML formats and converted XML to HTML for presentation.
4. (Optional) Captured packets using `tcpdump` for targeted hosts and analyzed with Wireshark.

## Findings (example — replace with your real results)
| IP Address | Open Ports (port/proto/service) | Service Version (if detected) | Notes / Risk |
|------------|---------------------------------|-------------------------------|--------------|
| 192.168.1.1 | 80/tcp (http), 443/tcp (https) | nginx 1.18.0                  | Router web UI — update firmware |
| 192.168.1.42 | 22/tcp (ssh) | OpenSSH 7.9p1 | Ensure key-based auth & strong passwords |

## Risk assessment
- High: Remote management services (RDP/SSH) exposed to WAN or weakly protected.
- Medium: Unencrypted protocols (FTP, Telnet) active.
- Low: Services with up-to-date software and local-only access.

## Recommendations
1. Close unused services and restrict access with firewall rules.
2. Apply latest security updates and firmware patches.
3. Enable strong authentication (SSH keys, MFA) and disable password login where possible.
4. Place management interfaces behind a VPN and restrict by IP.

## Attachments
- `scan_results_example.nmap` (sample) — replace with your real output.
- `scan_results_example.xml` (sample) — replace with your real XML output.
- `scan_results_example.html` (sample) — replace with your HTML-converted output.
