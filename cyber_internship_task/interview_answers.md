# Interview Questions — Answers

**1. What is an open port?**  
An open port is a TCP or UDP port on a host that is accepting connections or datagrams; it indicates a service is listening and may respond to network requests.

**2. How does Nmap perform a TCP SYN scan?**  
Nmap's TCP SYN scan (`-sS`) sends a SYN packet to target ports. If the port replies with SYN-ACK, Nmap marks it as open and typically sends an RST to avoid completing the TCP handshake. If the port replies with RST, it's closed. No response or ICMP messages can indicate filtered ports.

**3. What risks are associated with open ports?**  
Open ports can expose services that attackers may probe for vulnerabilities, misconfigurations, weak authentication, or known exploits. Unnecessary open ports increase attack surface.

**4. Explain the difference between TCP and UDP scanning.**  
TCP scanning involves establishing (or partially establishing) TCP connections (e.g., SYN scan). UDP scanning sends UDP packets and infers port state from ICMP unreachable responses or lack of response, which makes UDP scanning slower and less reliable.

**5. How can open ports be secured?**  
Close unnecessary services, use firewalls to restrict access, apply strong authentication, use encryption (TLS), keep software updated, and place sensitive services behind VPNs or internal networks.

**6. What is a firewall's role regarding ports?**  
A firewall controls traffic to and from hosts by allowing or blocking network ports and protocols based on rules, effectively limiting exposure of services to trusted networks or IPs.

**7. What is a port scan and why do attackers perform it?**  
A port scan is the process of probing a target to discover open ports and running services. Attackers perform scans to identify potential entry points, gather information about software versions, and prioritize targets for exploitation.

**8. How does Wireshark complement port scanning?**  
Wireshark captures and inspects network packets. It helps analyze the traffic generated during scanning, validate whether a service exchanged expected handshakes, and troubleshoot network behaviors or capture exploit attempts (for defensive analysis).
