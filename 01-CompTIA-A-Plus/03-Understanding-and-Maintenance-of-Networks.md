# CompTIA A+ — Understanding and Maintenance of Networks

**Course section:** CompTIA A+  
**Module:** Understanding and Maintenance of Networks  
**Progress:** Study guide added; learning in progress  
**Source:** Questions supplied by the learner. These model answers are study guidance, not a claim of exam completion or certification.

## Visual study aid

![Small office star topology](images/star-topology.svg)

---

## Day 1: Introduction to Networking Hardware

**Theory duration:** 1 hour  
**Status:** Incompleted

### Theory topics

Study the purpose and differences between:

- Modems and optical network terminals (ONTs)
- Routers
- Network switches
- Wireless access points
- Network cables, including Ethernet and fibre

Understand how these devices work together in a typical home network. A single home gateway may combine modem/ONT-related access equipment, router, switch ports and Wi-Fi access point functions.

### Practical assignment — CA work-from-home network inventory

**Scenario:** Build a network inventory for the fictional CA firm **Mehta & Shah Associates**. One partner works from home, using a home network in a way similar to your own.

**Important constraint:** Observe your own network only. Do not sign in to, reconfigure, reset, unplug, or otherwise change any modem, router, access point, phone or other network device. Do not include passwords, administrator credentials, public IP addresses, serial numbers, or other sensitive information in the submitted files.

#### Task 1 — Create the device inventory

Create a file named `ca_wfh_device_inventory.csv`.

List at least five devices on your own home network, for example:

- Modem or ONT
- Router
- Wi-Fi access point
- Laptop
- Mobile phone

Use these CSV columns:

```csv
device_name,role,wired_or_wifi,room,default_gateway
```

Add one row per role, even when a single physical box performs multiple roles. For example, if one home gateway acts as both router and Wi-Fi access point, record a separate row for each role and make it clear that both roles belong to the same physical device. Do not invent a device you cannot identify.

#### Task 2 — Identify the router using laptop network details

Save your laptop's network configuration to `ca_wfh_laptop_details.txt`.

- **Windows:** Run `ipconfig /all` in Command Prompt or PowerShell.
- **Linux:** Run `ip addr` and `ip route`.

Use the default gateway shown by the active network connection to identify the router/gateway in your inventory. Add the `default_gateway` column to the CSV if it is not already present. Put the gateway address only on the router row; leave it empty on every other row.

Treat the default gateway as evidence of the device acting as the laptop's next-hop router on that connection. In a combined home gateway, the same physical unit may provide multiple network roles.

#### Task 3 — Capture details while connected to your phone hotspot

Connect your laptop to your own phone's hotspot, then capture the laptop's network details again using the same operating-system command(s).

Save the output as `ca_wfh_hotspot_details.txt`.

In this setup, the phone commonly provides both the mobile internet connection and the local routing/hotspot function. Confirm that the default gateway in the hotspot capture differs from the default gateway in `ca_wfh_laptop_details.txt`. If it does not differ, stop and investigate the connection and captured interface; do not fabricate an address or result.

Before submitting, review both text files and redact unrelated adapter details or identifiers that could expose personal information. Keep only the minimum network details needed to demonstrate the active connection and default gateway.

#### Task 4 — Draw the network map

Create `ca_wfh_network_map.jpg`. A hand-drawn diagram photographed clearly is acceptable.

The map must show:

- Every device listed in your inventory
- Which connections are wired and which are Wi-Fi
- The cable or wireless link between each connected pair of devices
- The real default gateway address from the home-network capture
- The different default gateway from the phone-hotspot capture, clearly labelled as the hotspot scenario

Do not guess connections. If a device's exact connection path is unknown, label it as unknown rather than inventing it.

#### Submission checklist

Submit these four files:

- [ ] `ca_wfh_device_inventory.csv`
- [ ] `ca_wfh_laptop_details.txt`
- [ ] `ca_wfh_hotspot_details.txt`
- [ ] `ca_wfh_network_map.jpg`

**Completion status:** Incompleted until all four files are prepared, checked for sensitive information, and submitted for review. Do not mark the assignment complete merely because the instructions have been added to GitHub.

---

## Interview questions and model answers

### 1. What is the main purpose of a modem in a network?
A modem (modulator-demodulator) adapts data signals for transmission over an internet service provider's access medium, such as cable, DSL or cellular, and connects the customer's network to the provider. A modem is not necessarily a router: a separate router may provide local routing, DHCP, NAT, firewalling and Wi-Fi. Many home gateways combine modem and router functions.

### 2. Explain the difference between a router and a switch.
A **switch** primarily connects devices within a LAN and forwards Ethernet frames using MAC addresses. A **router** connects different IP networks and forwards packets using IP addresses and routing information—for example, connecting a LAN to the internet. A router may also provide NAT, DHCP, firewalling and Wi-Fi. A switch generally adds wired LAN ports.

### 3. What is an access point, and when would you use one?
A wireless access point (AP) lets Wi-Fi devices connect to a wired LAN. Use one to extend wireless coverage or provide managed Wi-Fi in larger offices. An AP commonly connects to a switch over Ethernet and may receive power using PoE. It usually bridges wireless clients onto the LAN; it is not necessarily a router.

### 4. Name two types of network cables commonly used in LANs.
- **Twisted-pair copper Ethernet**, such as Cat5e, Cat6 or Cat6a, commonly using 8P8C (often called RJ45) connectors.
- **Fiber-optic cable**, which carries data as light through glass or plastic fiber and is common for longer-distance or high-bandwidth links.
The correct choice depends on speed, distance, environment, equipment ports and budget.

### 5. What does a blinking green LED next to an Ethernet port usually indicate?
On many devices, a blinking link/activity LED indicates an established Ethernet link with data being transmitted or received. A steady light may indicate link, while colour can indicate speed or status. Meanings vary by manufacturer, so check the device manual.

### 6. How would you identify a switch and a router by looking at their ports and labels?
A typical switch has several similar numbered LAN/Ethernet ports. A typical router may have a WAN/Internet port separate from LAN ports, plus status indicators and sometimes Wi-Fi antennas. Port count and appearance are clues, not proof: check labels and the model documentation. Some routers contain an integrated switch.

### 7. What is an IP address, and why is it important?
An Internet Protocol (IP) address is a logical address assigned to a network interface so devices can identify and communicate with each other. IPv4 addresses are 32 bits, commonly written as four decimal octets; IPv6 addresses are 128 bits, written in hexadecimal groups. Together with subnet and routing information, an IP address helps a device determine whether a destination is local or must be reached through a router.

### 8. Describe the steps to set up a router with its default settings.
1. Read the setup guide and connect power and the ISP/WAN connection as instructed.
2. Connect a computer to a LAN port or the router's initial Wi-Fi.
3. Open the documented setup address or official application.
4. Sign in using supplied initial credentials and immediately change the administrator password.
5. Configure the WAN connection using the ISP's instructions; do not guess credentials or connection type.
6. Set a unique Wi-Fi name and strong password; use WPA2-AES or WPA3 where supported.
7. Check LAN addressing and DHCP settings for conflicts with other routers.
8. Update firmware using the manufacturer's official process, save settings and restart if needed.
9. Test wired and wireless connectivity.
Default settings are only a starting point. Never leave default administrator credentials or open Wi-Fi enabled.

### 9. What is the difference between a static and dynamic IP address?
A **static IP** is deliberately configured to remain consistent, either manually or through a DHCP reservation. It is useful when a device or service needs a predictable address. A **dynamic IP** is assigned automatically, commonly by DHCP, from an address pool and may change when its lease expires or the network changes. DHCP reduces manual work and helps prevent address conflicts.

### 10. You need to connect two computers directly using a cable. Which Ethernet cable would you use, and why?
Traditionally, a crossover cable was used between similar devices because it swaps transmit and receive pairs. Most modern Ethernet interfaces support Auto-MDI/MDI-X, so a standard straight-through patch cable usually works between modern computers. Check interface support and configure compatible IP addresses if no DHCP server is present.

### 11. What tool attaches an RJ45 connector to a network cable, and how does it work?
An Ethernet crimping tool (for an 8P8C modular plug) presses the plug's contacts through the conductor insulation and secures its strain relief. Strip the jacket carefully, arrange conductors using T568A or T568B, trim evenly, insert fully into the plug and crimp. Use plugs matched to solid or stranded cable as appropriate, then test with a cable tester.

### 12. Explain the main differences between Ethernet copper cables and fiber-optic cables.
Copper Ethernet carries electrical signals over twisted-pair conductors; fiber carries light through optical fiber. Fiber supports long distances and is immune to electromagnetic interference. Copper is common for short endpoint runs and is often simpler and less expensive to install. Both can support high data rates; actual speed and distance depend on cable category/type, Ethernet standard, transceivers and equipment. Fiber requires compatible optical interfaces and careful handling/cleaning.

### 13. Describe the process of creating a straight-through Ethernet cable.
1. Select a suitable cable category and matching 8P8C plugs.
2. Cut the cable and strip a small amount of jacket without damaging conductor insulation.
3. Arrange all eight conductors using the same standard at both ends—commonly T568B at both ends, or T568A at both ends.
4. T568B pin order: white/orange, orange, white/green, blue, white/blue, green, white/brown, brown.
5. Keep untwisting close to the plug, trim evenly and insert conductors fully in the correct order.
6. Crimp the plug and repeat the same standard at the other end.
7. Test all conductors with a cable tester for opens, shorts, reversals and split pairs.
A straight-through cable uses the same pinout standard at both ends.

### 14. What does the ping command do?
Ping sends ICMP Echo Request messages to a destination and listens for Echo Replies. It helps test IP reachability and measure round-trip time and packet loss. A failed ping does not always mean a device is offline: a firewall or network policy may block ICMP. Ping does not prove that every application or service is working.

### 15. How would you use traceroute to troubleshoot a network problem?
Traceroute (tracert on Windows) sends probes with increasing IP TTL values to show routers, or hops, along a route. Run it to the affected destination and look for where responses stop or latency increases. Missing hops do not necessarily prove a fault because routers may not respond to probes. Compare with other tests and investigate the relevant network segment. Examples: Windows: tracert example.com; Linux/macOS: traceroute example.com.

### 16. Two computers are connected to a switch but cannot communicate. How would you troubleshoot?
1. Check power and link/activity LEDs on both computers and the switch.
2. Inspect cables and ports; test with known-good patch cables and different ports.
3. Check interface status and IP settings using ipconfig on Windows or ip addr on Linux.
4. Confirm both devices are in the expected subnet and check for duplicate IP addresses.
5. Ping each device and the gateway; remember host firewalls may block ICMP.
6. On managed switches, check VLAN membership, port security and configuration.
7. Review firewall rules and test the required application/service, not only ping.
8. Record results and change one item at a time.

### 17. Write a short report outlining how to set up a basic network and test connectivity.
**Objective:** Connect two wired computers to a local network.  
**Equipment:** Router with DHCP, optional Ethernet switch, two computers and Cat5e/Cat6 patch cables.

**Procedure:** Connect the router LAN port to the switch; connect each computer to a switch port; power on and confirm link lights. Set clients to obtain IP settings automatically if DHCP is available. Inspect addresses, subnet masks, gateways and DNS using ipconfig /all on Windows or ip addr and ip route on Linux. Ping the gateway and then the other computer, considering firewall rules that may block ICMP. Test the required application or internet access if in scope.

**Conclusion:** Record topology, port layout, addressing, commands and results, plus faults and corrective actions. A successful ping is evidence of IP reachability, not proof that every service works.

### 18. One device on the network is much slower than others. What basic checks would you perform?
- Determine whether the issue affects one app, one destination or all traffic.
- Compare wired and Wi-Fi performance; check signal strength, distance, interference and band.
- Inspect Ethernet link speed, cable condition and negotiated duplex; test a known-good cable and port.
- Check IP configuration, DNS, gateway and possible address conflicts.
- Review CPU, memory, background downloads, updates and security alerts.
- Check VPN/proxy settings and application behaviour.
- Run controlled ping and throughput tests to the local gateway and an approved external endpoint.
- Compare results at the same time and check router, switch or ISP congestion.
Record measured results rather than relying only on impressions.

### 19. How could ChatGPT help troubleshoot a network setup problem, and why verify its suggestions?
Provide the topology, device models, operating systems, non-sensitive IP configuration, exact errors and tests already performed. Ask for a safe troubleshooting order and explanations of commands such as ipconfig, ip addr, ping and traceroute. Run one test at a time and compare results with expected behaviour. Verify commands and changes against official OS, router and switch documentation. AI may misunderstand the topology, suggest commands for the wrong OS or recommend unsafe settings, so verify before applying changes.

### 20. How could an AI tool help identify the cable needed for a network connection, and what information should you provide?
An AI tool can help compare cable types, but provide the exact device/port types at both ends (for example, copper Ethernet RJ45 or SFP optical ports), required speed, distance, environment, interference concerns and intended connection. Check the recommendation against equipment manuals and cabling standards. A vague description or photo alone may not be enough to identify a cable reliably.

### 21. Explain how to connect a new device, configure its IP settings and test connectivity.
1. Identify the network interface and connect Ethernet to the correct switch/router port or join the correct Wi-Fi SSID.
2. Confirm link lights or wireless association.
3. Use automatic IP configuration if the network provides DHCP/router advertisements. For a static address, obtain the correct address, subnet/prefix, gateway and DNS from the administrator.
4. Avoid duplicate addresses and ensure the address belongs to the correct subnet.
5. Inspect settings using ipconfig /all (Windows), ip addr and ip route (Linux), or macOS network settings.
6. Test the local stack, local IP and gateway with ping, then test an approved destination. ICMP may be blocked.
7. Test DNS using nslookup or dig, then test the actual application/service.
8. Record configuration and results without exposing sensitive network information.

### 22. Set up a small office network with wired and wireless devices. What hardware is needed, and how would you ensure communication?
**Hardware:** ISP connection and compatible modem/ONT; router/firewall; Ethernet switch; wireless access point(s); Cat5e/Cat6 patch cables; fiber where distance or optical ports require it; and a suitably sized UPS for network equipment if backup power is needed. PoE switches or injectors can power compatible APs.

**Setup and validation:**
1. Connect ISP handoff/modem/ONT to router WAN.
2. Connect router LAN to the switch.
3. Connect wired endpoints and APs to the switch.
4. Configure a private addressing plan, DHCP scope, gateway and DNS.
5. Configure secure Wi-Fi with WPA2-AES or WPA3 and strong credentials; provide guest access separately if needed.
6. Configure VLANs and firewall rules if staff, guest, voice or management traffic must be separated.
7. Confirm clients receive correct IP settings and can reach their gateway and required services.
8. Test wired/wireless coverage, DNS, printing, internet access and access controls.
9. Document topology, ports, addressing and recovery procedures.
Change default admin credentials, keep firmware updated and back up configurations securely.

---

## Practical knowledge checks

- Identify modem/ONT, router, switch and wireless AP roles in a network diagram.
- Make a straight-through cable using T568A or T568B at both ends and test it with a cable tester.
- Inspect IP configuration using ipconfig /all on Windows or ip addr and ip route on Linux.
- Use ping to test a gateway and another lab device; explain ICMP filtering.
- Use tracert or traceroute to inspect a route and explain missing hops.
- Draw and document a small office network with wired and wireless clients.

## Accuracy and safety notes

- Router LED meanings vary; consult the product manual.
- Modern Ethernet devices often support Auto-MDI/MDI-X, so a straight-through cable usually works for direct computer connections; verify device capabilities.
- Use the same T568A or T568B standard at both ends of a straight-through cable.
- A failed ping is not conclusive proof that a host is offline; ICMP may be filtered.
- Do not change production network settings, VLANs, firewall rules or router configurations without authorisation and a rollback plan.
- Verify AI-generated commands and configuration advice against official documentation and the actual network.
- This guide records study material only. It does not claim that the learner has completed the module, performed every practical task, passed a CompTIA exam or earned a certification.
