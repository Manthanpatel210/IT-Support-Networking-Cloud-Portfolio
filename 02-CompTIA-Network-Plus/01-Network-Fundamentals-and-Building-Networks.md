# N+ — Network Fundamentals and Building Networks

**Interview questions:** 49  
**Document type:** Study guide with model answers  
**Learning status:** Study guide added; learning in progress

These answers are written for beginner-to-intermediate study and interview preparation. Configuration examples are illustrative; syntax varies by operating system, device vendor and software version. Practise in a simulator or approved lab before changing a production network.

## Visual study aids

![Seven layers of the OSI model](images/osi-model.svg)

![Example small office star topology](images/star-topology.svg)

---

## 1. What is computer networking, and why is it important in modern organizations?

Computer networking is the connection of two or more computing devices so they can communicate and share data, applications, services and resources. Networks may be wired, wireless or a combination of both.

Organizations use networks to share files and printers, access business applications, communicate through email and video meetings, connect to cloud services, centralize backups, and manage systems securely. A well-designed network improves collaboration, availability, scalability and operational efficiency.

## 2. Can you describe the purpose of the OSI model in networking?

The Open Systems Interconnection (OSI) model is a seven-layer reference framework that describes how data moves between systems over a network. It separates communication into manageable functions and gives vendors and engineers a common language.

It helps with protocol design, interoperability, learning and troubleshooting. For example, if a cable is disconnected, investigate the Physical layer; if an IP route is missing, investigate the Network layer; if an application cannot resolve a hostname, investigate DNS at the Application layer.

## 3. Name all seven layers of the OSI model in order, starting from the lowest layer.

From lowest to highest:

1. **Physical** — transmits raw bits as electrical, optical or radio signals.
2. **Data Link** — frames, MAC addresses and communication on a local link.
3. **Network** — logical addressing and routing between networks.
4. **Transport** — end-to-end transport, ports, reliability and flow control.
5. **Session** — establishes, manages and terminates communication sessions.
6. **Presentation** — data format translation, encryption and compression.
7. **Application** — network services used by applications, such as HTTP, DNS and SMTP.

A useful memory aid from Layer 7 down to Layer 1 is: Application, Presentation, Session, Transport, Network, Data Link, Physical.

## 4. Give one real-world example of a protocol or device that operates at the Data Link layer of the OSI model.

Ethernet (IEEE 802.3) is a Data Link layer technology. Ethernet frames contain source and destination MAC addresses. A Layer 2 Ethernet switch learns source MAC addresses and forwards frames toward the appropriate switch port.

Wi-Fi (IEEE 802.11) also includes Data Link layer functions. A network interface card (NIC) implements Data Link functions as well as Physical layer signalling.

## 5. Using Wireshark, how would you identify which layer of the OSI model a captured packet belongs to?

I would capture traffic on the correct network interface, select a packet, and expand the **Packet Details** pane. I would inspect the encapsulated protocol headers:

- Frame details and physical capture metadata relate to the capture/link context.
- Ethernet II or 802.11 details, including MAC addresses, indicate Data Link.
- IPv4 or IPv6 source and destination addresses indicate Network.
- TCP or UDP headers and port numbers indicate Transport.
- Protocols such as HTTP, DNS, DHCP or TLS indicate Application-level traffic.

A packet normally contains several encapsulated layers, so it is more accurate to identify the protocols present at each layer rather than assign the entire packet to only one layer. Wireshark's protocol tree and display filters help with this analysis.

## 6. Draw a diagram of the OSI model and provide an example of a protocol or device for each layer.

| OSI layer | Main purpose | Example |
|---|---|---|
| 7 — Application | Network services for applications | HTTP, DNS, SMTP |
| 6 — Presentation | Data format, encryption, compression | TLS-related presentation functions, character encoding |
| 5 — Session | Session establishment and management | RPC, session-control functions |
| 4 — Transport | End-to-end delivery and ports | TCP, UDP |
| 3 — Network | Logical addressing and routing | IPv4, IPv6, routers |
| 2 — Data Link | Frames and MAC addressing | Ethernet, Wi-Fi, Layer 2 switches |
| 1 — Physical | Signals and media | Copper cable, fibre, radio, repeaters |

Text diagram (top to bottom):

```text
+---------------------------+
| 7. Application             | HTTP, DNS
+---------------------------+
| 6. Presentation            | Encoding, encryption
+---------------------------+
| 5. Session                 | Session management
+---------------------------+
| 4. Transport               | TCP, UDP
+---------------------------+
| 3. Network                 | IPv4, IPv6, routing
+---------------------------+
| 2. Data Link               | Ethernet, MAC, switches
+---------------------------+
| 1. Physical                | Copper, fibre, radio
+---------------------------+
```

Some examples do not fit perfectly into one OSI layer because real protocols and implementations can span multiple layers. The table is a learning guide.

## 7. What is the difference between a physical topology and a logical topology in networking?

A **physical topology** describes how devices, cables, ports and wireless access points are physically arranged. A **logical topology** describes how data flows between devices and how the network behaves, regardless of the physical layout.

For example, devices may be physically connected to a central switch in a star, while VLANs and routing determine the logical paths and separation of traffic.

## 8. Explain the main characteristics of star, bus, and mesh topologies.

- **Star:** Every endpoint connects to a central switch or hub. It is easy to expand and troubleshoot. If one endpoint cable fails, usually only that endpoint is affected; if the central device fails, many devices lose connectivity.
- **Bus:** Devices share one main cable. It is simple and inexpensive for small legacy setups, but a backbone failure can affect the whole segment and performance degrades as traffic increases. It is uncommon in modern LANs.
- **Mesh:** Devices have multiple interconnections. Full mesh connects every node to every other node; partial mesh connects selected nodes. It offers resilience and multiple paths but costs more and is more complex to manage.

## 9. How would you simulate a star topology using Cisco Packet Tracer?

1. Open Packet Tracer and place one switch in the workspace.
2. Add several PCs around the switch.
3. Select **Copper Straight-Through** (or use the automatic connection tool) and connect each PC's Ethernet interface to a separate switch port.
4. Assign each PC a unique IP address in the same subnet, for example 192.168.10.11/24, 192.168.10.12/24 and 192.168.10.13/24.
5. Wait for the links to become active.
6. Open each PC's command prompt and use `ping` to test another PC.
7. Use Simulation mode to observe ARP and ICMP traffic.

The switch is the central point, and each PC has its own link to it, forming a star.

## 10. What are the main layers of the TCP/IP model, and how do they compare to the OSI model?

A common four-layer TCP/IP model is:

1. **Application** — combines OSI Application, Presentation and Session.
2. **Transport** — corresponds to OSI Transport.
3. **Internet** — corresponds to OSI Network.
4. **Network Access (Link)** — combines OSI Data Link and Physical.

The TCP/IP model describes the protocol suite used on the Internet and modern networks. The OSI model is a more detailed seven-layer reference model. Some textbooks use a five-layer Internet model by separating Physical from Data Link.

## 11. Give an example of a protocol used at the Transport layer of the TCP/IP model.

**TCP (Transmission Control Protocol)** provides a reliable, connection-oriented byte stream. It uses acknowledgements, sequence numbers and retransmissions to help ensure data arrives in order.

**UDP (User Datagram Protocol)** is connectionless and has lower protocol overhead. It does not itself guarantee delivery, ordering or retransmission. It is commonly used for real-time voice/video, DNS queries and other applications that implement their own reliability or can tolerate some loss.

## 12. Analyze a packet header in Wireshark and explain how you determine which TCP/IP layer it corresponds to.

I would select a captured packet and expand its protocol tree:

- **Network Access:** Ethernet or Wi-Fi header, including MAC addresses.
- **Internet:** IPv4 or IPv6 header, including source and destination IP addresses.
- **Transport:** TCP or UDP header, including source and destination port numbers.
- **Application:** HTTP, DNS, DHCP, TLS or another application protocol and its fields, when visible.

For example, a DNS query over UDP may show Ethernet, IP, UDP and DNS details in one packet. That packet therefore contains information associated with several TCP/IP layers.

## 13. What is the structure of an IPv4 address, and how does it differ from an IPv6 address?

IPv4 is a **32-bit** address, normally written as four decimal octets separated by dots, such as `192.168.1.10`. Each octet ranges from 0 to 255.

IPv6 is a **128-bit** address, written as eight groups of hexadecimal digits separated by colons, such as `2001:db8:1::10`. Leading zeros in a group can be omitted, and one continuous sequence of zero groups can be compressed using `::` once in an address.

IPv6 provides a vastly larger address space and has features designed for modern large-scale networks. IPv4 and IPv6 are different protocols; devices and networks may use dual stack to support both.

## 14. Explain what a subnet mask is and why it is used in IP addressing.

A subnet mask identifies which bits of an IPv4 address represent the network prefix and which represent the host portion. For example, `255.255.255.0` is equivalent to `/24`: the first 24 bits identify the network, and the remaining 8 bits identify host addresses within that subnet.

Subnet masks help devices determine whether a destination is local or must be reached through a router. Subnetting also supports address planning, traffic separation, security boundaries and efficient network management.

## 15. Given the IP address 192.168.10.0/24, how many usable host addresses are available in this network?

A /24 leaves 8 host bits, so it contains (2^8 = 256) total IPv4 addresses. In a traditional IPv4 subnet, subtract the network address and broadcast address:

**256 − 2 = 254 usable host addresses.**

The network address is 192.168.10.0 and the broadcast address is 192.168.10.255. The usual host range is 192.168.10.1 through 192.168.10.254.

## 16. Assign a static IPv4 address to a computer and verify connectivity with another device on the same subnet. Describe your steps.

1. Confirm the correct subnet and ensure the chosen address is not already in use or reserved by DHCP.
2. Open the computer's network adapter settings.
3. Select IPv4 properties and enter an unused address, subnet mask, default gateway (if needed) and DNS server.
4. For a same-subnet test, configure the second device with a different unused address in the same subnet and matching mask.
5. Check the configuration using `ipconfig /all` on Windows or `ip addr` on Linux.
6. Test connectivity with `ping <other-device-IP>`.
7. If ping fails, check link status, addresses, subnet masks, VLAN membership, firewall rules and whether ICMP is allowed.

Example lab addresses: PC-A 192.168.10.10/24 and PC-B 192.168.10.20/24. A default gateway is not needed for communication within the same subnet.

## 17. Calculate the network address, broadcast address, and first and last usable IP addresses for the subnet 10.0.5.0/28.

A /28 leaves 4 host bits, giving (2^4 = 16) total addresses. The block size is 16.

- **Network address:** 10.0.5.0
- **First usable:** 10.0.5.1
- **Last usable:** 10.0.5.14
- **Broadcast address:** 10.0.5.15
- **Usable hosts:** 14

The subnet mask is 255.255.255.240.

## 18. What is CIDR notation, and how is it different from the traditional subnet mask?

Classless Inter-Domain Routing (CIDR) expresses the network prefix as a slash followed by the number of network bits. For example, `192.168.1.0/24`.

A traditional subnet mask writes the same boundary in dotted-decimal form, such as `255.255.255.0`. Both describe the same network/host division; CIDR is shorter and supports flexible prefix lengths rather than relying on old class-based address boundaries.

## 19. Describe the differences between straight-through and crossover cables. When would you use each?

A traditional **straight-through** Ethernet cable uses the same wiring standard at both ends (T568A-to-T568A or T568B-to-T568B). It has historically been used to connect unlike device types, such as a PC to a switch.

A traditional **crossover** cable uses T568A at one end and T568B at the other, crossing the transmit and receive pairs. It has historically been used to connect like devices, such as switch-to-switch or PC-to-PC, when auto-MDI/MDI-X is unavailable.

Many modern Ethernet ports support auto-MDI/MDI-X, so they can automatically adapt and work with either cable type. Follow the device and cabling requirements.

## 20. Name three common types of network connectors and where each is typically used.

- **RJ45 (8P8C):** Commonly used with twisted-pair Ethernet copper cabling.
- **LC or SC fibre connector:** Used with fibre-optic links; LC is common in modern high-density networking, while SC is also found in fibre installations.
- **F-type coaxial connector:** Commonly used with coaxial cable for cable broadband, television and related RF connections.

The connector must match the cable, transceiver and equipment interface.

## 21. How would you divide a network into four equal subnets, and assign IP addresses to devices in each subnet?

To create four equal subnets from a /24 network, borrow 2 host bits because (2^2 = 4). The new prefix is /26. Each subnet has 64 total addresses and normally 62 usable host addresses.

Example using 192.168.10.0/24:

| Subnet | Network | Usable host range | Broadcast |
|---|---|---|---|
| 1 | 192.168.10.0/26 | 192.168.10.1–192.168.10.62 | 192.168.10.63 |
| 2 | 192.168.10.64/26 | 192.168.10.65–192.168.10.126 | 192.168.10.127 |
| 3 | 192.168.10.128/26 | 192.168.10.129–192.168.10.190 | 192.168.10.191 |
| 4 | 192.168.10.192/26 | 192.168.10.193–192.168.10.254 | 192.168.10.255 |

Assign each department or group a subnet, reserve gateway and infrastructure addresses, and allocate the remaining addresses through documented static assignments or DHCP scopes.

## 22. Document the steps you would follow to create a subnet plan for a small office with three departments.

1. Gather the number of users, devices, servers, printers, wireless clients and expected growth for each department.
2. Identify security and access requirements between departments.
3. Choose a private IP address range that does not conflict with existing networks or VPN-connected sites.
4. Calculate subnet sizes with enough usable addresses and room for growth.
5. Assign a separate subnet and, where appropriate, a VLAN to each department.
6. Reserve gateway, network infrastructure, server and printer addresses.
7. Define DHCP scopes, DNS settings, default gateways and any static reservations.
8. Plan inter-VLAN routing and firewall access rules using least privilege.
9. Document network IDs, masks, address ranges, VLAN IDs, gateways and owners.
10. Test connectivity, isolation, DHCP, DNS and access to approved shared services before deployment.

## 23. What is the Ethernet standard, and what are some common Ethernet specifications used today?

Ethernet is a family of wired LAN technologies standardized mainly by IEEE 802.3. It defines physical signalling and Data Link functions, including frame formats and MAC addressing.

Common examples include:

- **100BASE-TX:** 100 Mbps over twisted-pair copper.
- **1000BASE-T:** 1 Gbps over twisted-pair copper, typically Cat5e or better within supported distance limits.
- **10GBASE-T:** 10 Gbps over twisted-pair copper, with cable category and distance requirements depending on the installation.
- **Fibre Ethernet variants:** Such as 10GBASE-SR and 1000BASE-SX, using optical fibre and appropriate transceivers.

The exact speed depends on the Ethernet standard, cable/fibre type, distance, transceiver and equipment capability.

## 24. Explain the main differences between Fast Ethernet and Gigabit Ethernet.

**Fast Ethernet** commonly refers to 100 Mbps Ethernet (for example, 100BASE-TX). **Gigabit Ethernet** provides 1,000 Mbps (1 Gbps), ten times the nominal data rate.

Gigabit Ethernet supports higher throughput and is common for modern desktop, access-switch and server connections. Both can use twisted-pair copper, but Gigabit Ethernet requires compatible cabling and ports at both ends. Actual application throughput is lower than the link rate because of protocol overhead and other factors.

## 25. Which tool would you use to test basic network connectivity between two devices, and how does it work?

I would use **ping**. It sends ICMP Echo Request messages to the destination and listens for ICMP Echo Replies.

The output can show whether the destination responds, along with round-trip time and packet loss. A failed ping does not always mean the device is offline: a firewall may block ICMP, or the return path may be unavailable. I would combine ping with other checks.

## 26. How would you use traceroute to diagnose a network connectivity problem?

Traceroute (called `tracert` on Windows and commonly `traceroute` on Linux/macOS) displays the network hops between the source and destination. It uses packets with increasing TTL or hop-limit values so that routers along the path may respond when the value expires.

I would run a trace to the destination and examine where responses stop, become slow or change. This can help identify a routing or upstream path issue. However, routers may filter or deprioritize traceroute probes, so a missing response at one hop does not by itself prove that router is faulty.

## 27. You used nslookup and found that a domain name is not resolving. What could be the reasons?

Possible causes include:

- A spelling mistake or incorrect domain name.
- The configured DNS server is unreachable or unavailable.
- Incorrect DNS settings or DHCP-provided DNS information.
- A missing, incorrect or recently changed DNS record.
- A local DNS cache containing stale information.
- Firewall rules blocking DNS traffic (usually UDP/TCP port 53).
- A VPN, split-DNS or network configuration issue.
- A temporary problem with the authoritative DNS service or delegation.

I would verify connectivity, check the configured resolver with `ipconfig /all` or `resolvectl status`, query a known-good DNS server where permitted, and compare results. Example: `nslookup example.com`.

## 28. Create a table comparing the main features of switches, routers, hubs, firewalls, and access points.

| Device | Main purpose | Typical operation | Key point |
|---|---|---|---|
| Hub | Repeats incoming bits to all other ports | Physical layer (Layer 1) | No MAC learning; largely obsolete |
| Switch | Connects devices within a LAN and forwards frames | Usually Data Link (Layer 2); multilayer switches can also route | Learns MAC addresses and forwards selectively |
| Router | Connects different IP networks | Network layer (Layer 3) | Uses routing tables to choose paths |
| Firewall | Enforces traffic security policy | Can inspect multiple layers | Allows or blocks traffic based on rules and inspection |
| Access point | Connects wireless clients to a wired LAN | Mainly Layer 2 bridging, with radio at Layer 1 | Provides Wi-Fi; a standalone AP does not necessarily route |

Some consumer devices combine router, firewall, switch and wireless access point functions in one unit.

## 29. How can you identify the ports and functions of common network devices in a physical setup?

1. Read the device label, model number and manufacturer documentation.
2. Inspect port labels such as WAN, LAN, Console, SFP/SFP+, PoE, USB and management.
3. Identify port types: RJ45 copper, fibre transceiver slots, coaxial or console connectors.
4. Check link/activity LEDs and the port status in the device management interface.
5. Trace cables carefully and document what each port connects to.
6. Never assume a port's purpose from its shape alone; verify the model's documentation before connecting equipment.

## 30. What is the main function of a switch in a network, and how does it differ from a hub?

A switch connects devices on a LAN and forwards Ethernet frames based on its MAC address table. It learns the source MAC address on each incoming frame and forwards known unicast traffic through the appropriate port. Unknown unicast, broadcast and some multicast traffic may be flooded within the relevant VLAN.

A hub simply repeats incoming signals to all other ports. It does not learn MAC addresses or make forwarding decisions. Switches provide more efficient communication and typically give each port its own collision domain.

## 31. Describe the role of a firewall in a network. What types of traffic can it control?

A firewall enforces a security policy by allowing, denying or inspecting network traffic. Rules may use source and destination IP addresses, protocols, ports, connection state, interfaces, applications or other inspection features.

For example, a firewall may allow outbound web traffic, permit approved inbound HTTPS to a public server, block unsolicited inbound connections, or restrict communication between departments. Firewalls may be network-based or host-based and may include stateful inspection or next-generation application controls.

## 32. What are VLANs, and why are they used in switched networks?

A Virtual LAN (VLAN) logically separates a Layer 2 switched network into distinct broadcast domains. Devices in different VLANs are separated at Layer 2 and generally need a router or Layer 3 switch to communicate.

VLANs help organize users and devices, reduce unnecessary broadcast traffic, improve manageability and support security segmentation. VLANs alone are not a complete security boundary; inter-VLAN traffic should be controlled with appropriate routing and firewall/access-control policies.

## 33. How would you configure a VLAN on a managed switch?

The exact commands depend on the switch vendor. In a Cisco IOS-style lab, a basic example is:

```text
enable
configure terminal
vlan 10
 name SALES
exit
interface gigabitEthernet 0/1
 switchport mode access
 switchport access vlan 10
 no shutdown
end
show vlan brief
```

I would first confirm the VLAN ID and port plan, create the VLAN, assign the correct access ports, and verify membership. For links carrying multiple VLANs, configure a trunk and allow only the required VLANs. Test client addressing and connectivity, and save the configuration according to the device's procedures.

## 34. What is static routing, and how does it differ from dynamic routing?

**Static routing** means an administrator manually configures routes. It is predictable and simple for small or stable networks, but routes must be updated manually when the topology changes.

**Dynamic routing** uses routing protocols such as OSPF or BGP to exchange route information and adapt to topology changes. It scales better in larger or changing networks but requires protocol configuration, monitoring and design.

## 35. Configure a static route between two routers in a simulation environment. What are the key steps?

For a simple lab, suppose Router A connects to LAN 192.168.1.0/24 and Router B connects to LAN 192.168.2.0/24. The routers share a transit network, and Router A can reach Router B at 10.0.0.2.

On a Cisco IOS-style Router A, add a route to Router B's LAN:

```text
enable
configure terminal
ip route 192.168.2.0 255.255.255.0 10.0.0.2
end
show ip route
```

On Router B, add the return route to Router A's LAN using Router A's transit IP as the next hop:

```text
enable
configure terminal
ip route 192.168.1.0 255.255.255.0 10.0.0.1
end
show ip route
```

Then verify interface addresses and status, check both routing tables, and ping between LAN devices. The next-hop addresses must match the actual transit link in the simulation. Save the configuration if required.

## 36. Explain the purpose of routing protocols like RIP or OSPF.

Routing protocols allow routers to exchange information about reachable networks and select routes.

- **RIP (Routing Information Protocol):** A distance-vector protocol that uses hop count as its metric and has a maximum of 15 hops to a destination. It is simple but has limited scalability.
- **OSPF (Open Shortest Path First):** A link-state protocol that builds a view of the network topology and calculates shortest paths using cost. It supports hierarchical areas and is commonly used in enterprise networks.

Both help routers learn routes dynamically, but the appropriate protocol depends on network size, design and requirements.

## 37. What is the difference between Access Points and Wireless Routers?

A wireless **access point (AP)** provides Wi-Fi connectivity and bridges wireless clients onto an existing LAN. It typically relies on another device for routing, DHCP and Internet gateway services.

A **wireless router** commonly combines an access point with routing, NAT, DHCP and basic firewall functions. In a home or small office, one device may perform all these roles. In larger networks, separate APs and routers provide more flexibility and centralized management.

## 38. How would you configure a basic software firewall to block incoming traffic on a specific port?

On Windows, using Windows Defender Firewall with Advanced Security:

1. Open **Windows Defender Firewall with Advanced Security**.
2. Select **Inbound Rules** and choose **New Rule**.
3. Select **Port**, then choose TCP or UDP as required.
4. Enter the specific local port number.
5. Select **Block the connection**.
6. Apply the rule to the appropriate network profiles (Domain, Private, Public) according to policy.
7. Give the rule a clear name and finish.
8. Verify the rule is enabled and test the intended service from an authorized test device.

Example: blocking inbound TCP port 8080. Confirm that blocking the port will not disrupt a required service or remote administration.

## 39. Document the steps to allow only HTTP and HTTPS traffic through a firewall.

First clarify the scope: “only HTTP and HTTPS” should apply to a defined host, VLAN or security zone, not automatically to every device or all traffic in an organization.

For a controlled lab policy:

1. Identify the source and destination networks and the firewall interfaces/zones.
2. Create allow rules for TCP destination port 80 (HTTP) and TCP destination port 443 (HTTPS) to the approved destinations.
3. Add any explicitly required supporting rules, such as DNS to approved resolvers; without DNS, users may not be able to resolve website names.
4. Deny other traffic within the policy scope after the required allow rules.
5. Enable logging for denied traffic where appropriate.
6. Test permitted HTTP/HTTPS access and confirm other unapproved ports are blocked.
7. Document the rules, exceptions, owner and review date.

Do not apply a blanket deny policy without accounting for DNS, DHCP, management, authentication and other essential network services.

## 40. Describe how you would create a physical network topology in Cisco Packet Tracer for a small office.

1. Add an Internet/cloud representation if needed, a router, a switch, PCs, a printer and an access point.
2. Connect the router to the switch and connect wired endpoints to switch ports.
3. Connect the access point to the switch and add wireless clients.
4. Select appropriate copper or fibre connections supported by the simulated devices.
5. Assign IP addresses, subnet masks, default gateways and DNS settings.
6. Configure wireless SSID and security settings in the simulation.
7. Verify link status and test connectivity using ping.
8. Label devices and links, then save the Packet Tracer project.

## 41. What are the steps to configure a small network with multiple subnets and VLANs in a simulation tool?

1. Plan the VLAN IDs, names, subnets, gateways and which switch ports belong to each department.
2. Create the VLANs on the managed switches.
3. Assign endpoint ports as access ports in the correct VLANs.
4. Configure trunk links between switches and to the router or Layer 3 switch, allowing only required VLANs.
5. Configure a gateway interface for each VLAN using router-on-a-stick or Layer 3 switch SVIs.
6. Configure DHCP scopes or static IP addresses for each subnet.
7. Add routing and firewall/ACL rules to control inter-VLAN communication.
8. Verify VLAN membership, trunk status, IP settings, routing tables and connectivity.
9. Test both allowed and intentionally blocked traffic, then document the design.

## 42. Explain the difference between layer 2 and layer 3 switches.

A **Layer 2 switch** forwards Ethernet frames using MAC addresses within VLANs. It does not normally route traffic between IP subnets.

A **Layer 3 switch** supports Layer 2 switching and can also route IP packets between VLANs or networks using routing features such as switched virtual interfaces (SVIs) and static or dynamic routes, depending on the model and licence.

Layer 3 switches are often used in campus networks to provide high-speed inter-VLAN routing. Security policies may still be needed to control traffic between VLANs.

## 43. How does wireless networking differ from wired networking in terms of security and reliability?

**Wired networking** uses physical cabling, generally offers predictable performance and is less exposed to over-the-air interception. Physical access to ports still needs to be controlled.

**Wireless networking** uses radio signals, allows mobility and is easier to deploy without cabling, but it can experience interference, congestion, signal loss and coverage gaps. It also requires strong authentication and encryption.

For Wi-Fi, use WPA2-AES or WPA3 where supported, strong credentials or enterprise authentication, updated firmware, guest-network isolation and careful access-point placement. Both wired and wireless networks need segmentation, patching, monitoring and access controls.

## 44. What are the key steps in configuring an IPv6 address on a device?

1. Determine the IPv6 prefix assigned to the subnet, usually supplied by the network administrator or ISP.
2. Configure the address manually or use an approved automatic method such as SLAAC or DHCPv6.
3. Configure or learn the default gateway; IPv6 commonly uses router advertisements for this.
4. Configure DNS resolver addresses.
5. Verify the configuration with `ipconfig /all` on Windows or `ip -6 addr` and `ip -6 route` on Linux.
6. Test local and remote IPv6 connectivity using `ping -6` or `traceroute -6`/platform equivalents.
7. Check firewall rules and ensure IPv6 is properly secured rather than assuming IPv4 firewall policy covers it.

## 45. Integrative: How would you use both subnetting and VLANs to segment a company's network for improved security and performance?

I would group devices by business function and risk, then assign each group a VLAN and a corresponding IP subnet. For example, Finance, HR, Guest Wi-Fi and IT management could each have separate VLANs and subnets.

Access ports place endpoints into the correct VLAN, while trunks carry approved VLANs between switches. A Layer 3 switch or router provides inter-VLAN routing. ACLs or firewalls then allow only the traffic each group needs, such as access to shared DNS or approved application servers, while restricting guest access to internal systems.

I would document the address plan, gateways, DHCP scopes and rules, and test both connectivity and isolation. VLANs and subnetting support segmentation, but security depends on correctly enforced access policies and ongoing monitoring.

## 46. Integrative: If a user cannot access a website, how would you use network testing tools and knowledge of OSI/TCP-IP layers to troubleshoot the problem?

I would use a structured, bottom-up approach while confirming whether the issue affects one user or many:

1. **Physical/Link:** Check Wi-Fi connection, cable, link lights and network adapter status.
2. **IP configuration:** Use `ipconfig /all` or `ip addr` to check the IP address, subnet mask/prefix, gateway and DNS.
3. **Local connectivity:** Ping the loopback address and local IP, then the default gateway where ICMP is permitted.
4. **Routing/Internet path:** Ping a known external IP and use `tracert` or `traceroute` to inspect the path.
5. **DNS:** Use `nslookup` to see whether the domain resolves.
6. **Transport/Application:** Check whether TCP port 443 or 80 is reachable using an approved tool, and test another browser or website.
7. **Security/proxy:** Check firewall, VPN, proxy, content filtering and certificate errors.
8. **Escalate and document:** Record error messages, timestamps, tests and results, then escalate with evidence if the issue is upstream.

A successful ping does not prove that HTTPS works, and a failed ping may simply mean ICMP is blocked.

## 47. Integrative: When designing a network for a new office, how would you decide which topologies, devices, and addressing schemes to use?

I would first gather requirements: number of users, devices, applications, wireless coverage, Internet links, security needs, availability targets, budget and expected growth.

For a typical office, a hierarchical star design is practical: endpoints connect to access switches, which connect to distribution/core equipment and routers/firewalls. I would choose managed switches, business-grade access points, appropriate firewall/router capacity and redundant links or devices where justified.

I would select private IPv4 subnets and IPv6 support based on requirements, reserve address space for growth, and create VLANs for departments, servers, voice, guests and management where appropriate. I would plan DHCP, DNS, routing, Wi-Fi security, monitoring, backups and documentation. Finally, I would test performance, coverage, failover and security before deployment.

## 48. How could you use an AI assistant to help you troubleshoot a network issue or write a configuration, and why is it important to verify the AI's suggestions?

An AI assistant can help explain error messages, suggest a troubleshooting sequence, interpret command output, draft configuration examples, create subnetting tables and summarize vendor documentation.

However, AI output can be incomplete, outdated or wrong. I would verify every command against the device vendor's current documentation, check interface names and software versions, validate addressing and security rules, and test in a simulator or lab. I would never paste unreviewed AI-generated configuration into production. I would also remove passwords, keys, public IP details and other sensitive information before sharing logs.

## 49. If you were using a tool like ChatGPT to quickly generate subnetting plans or configuration scripts, what would you double-check before applying them to a real network?

I would verify:

- Network address, prefix length, subnet mask, broadcast address and usable host range.
- No overlapping subnets with existing LANs, VPNs, cloud networks or partner networks.
- Correct VLAN IDs, interface names, trunk/access modes and allowed VLAN lists.
- Default gateways, DHCP scopes, DNS settings and static reservations.
- Routing paths, next-hop addresses and return routes.
- Firewall and ACL rules, ensuring least-privilege access and no unintended exposure.
- Syntax and compatibility with the exact device model, operating system and software version.
- Management access, backups, rollback plan and maintenance window.
- The result in a simulator or test environment before production use.

AI-generated plans are drafts, not authoritative network designs. A qualified administrator should review and approve changes before deployment.

---

## Key commands for practice

| Command | Typical use |
|---|---|
| `ipconfig /all` | View Windows IP configuration |
| `ip addr` | View Linux interface addresses |
| `ping <IP-or-hostname>` | Test reachability with ICMP |
| `tracert <host>` / `traceroute <host>` | Inspect the routed path |
| `nslookup <domain>` | Query DNS |
| `arp -a` | View the IPv4 ARP cache |
| `ip route` | View Linux routing table |
| `show vlan brief` | View VLANs on Cisco IOS-style switches |
| `show interfaces trunk` | Check trunk ports on Cisco IOS-style switches |
| `show ip route` | View routes on Cisco IOS-style routers |

Commands and output differ across platforms and vendors. Use the appropriate command reference for the system you are working on.

## Study and lab checklist

- [ ] Explain the OSI and TCP/IP models without notes.
- [ ] Identify Ethernet, IP, TCP/UDP and application fields in Wireshark.
- [ ] Calculate /24, /26 and /28 IPv4 subnets.
- [ ] Configure static IP addresses and test connectivity.
- [ ] Build a star topology in Cisco Packet Tracer.
- [ ] Create VLANs, assign access ports and configure a trunk in a lab.
- [ ] Configure and verify static routes between two routers.
- [ ] Troubleshoot a simulated DNS or website-access issue.
- [ ] Save diagrams, sanitized command output and lab reflections as evidence.

**Progress note:** This guide contains 49 model answers. It is a study resource; it does not mean the module has been completed or that the official CompTIA Network+ certification has been earned.
