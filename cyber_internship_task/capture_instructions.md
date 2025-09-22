# Packet Capture Instructions (safe & minimal)

**NOTE:** Only capture traffic on networks you own or have permission to analyze.

## Using tcpdump (command-line)
1. List interfaces:
   `sudo tcpdump -D`
2. Capture traffic for a specific host to a file:
   `sudo tcpdump -i <iface> host 192.168.1.42 -w host42.pcap`
3. Stop capture with Ctrl+C. Open the `.pcap` in Wireshark for analysis.

## Using Wireshark (GUI)
- Open Wireshark, select the interface with active traffic, and use a capture filter like:
  `net 192.168.1.0/24` or `host 192.168.1.42` to reduce noise.
- Start capture and save to a `.pcap` file when finished.

## Privacy
Packet captures may contain sensitive data (credentials, personal data). Keep `.pcap` files secure and avoid sharing publicly.
