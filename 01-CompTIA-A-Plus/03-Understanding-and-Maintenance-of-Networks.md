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


## Day 2: Routers and Switches

**Theory duration:** 30 minutes  
**Practical duration:** 30 minutes  
**Status:** Incompleted

### Theory topics

Understand the basic functions and differences between routers and switches.

- **Router:** Connects different IP networks and forwards packets using IP addresses and routing information. In a home network, it commonly acts as the default gateway and may also provide DHCP, NAT, firewalling and Wi-Fi.
- **Switch:** Connects devices within a local area network (LAN) and forwards Ethernet frames using MAC addresses. A switch commonly provides multiple wired Ethernet ports.
- **Home gateway:** Many home devices combine a router, Ethernet switch and wireless access point in one physical unit.

Remember: a router moves traffic between networks; a switch primarily connects devices within the same LAN. A router may contain an integrated switch, so the number of boxes does not always equal the number of network roles.

### Practical observation

Look at your router and, if available, a separate switch. Identify and record the printed names of their ports and front-panel LEDs. Observe their states; do not unplug cables, press reset buttons, change settings or sign in to either device.

### Practical assignment — Patel Kirana Mart head-office LAN observation

**Scenario:** Document the local network for a fictional **Patel Kirana Mart head office desk**, using your own laptop, phone and home router as the observation environment.

**Safety and privacy constraints:** Look and photograph only. Do not unplug or move connected cables, sign in to network devices, change settings, or press any buttons. Never publish your Wi-Fi password, router administrator credentials, serial number, public IP address or other private identifiers. Redact sensitive details from photographs and command output before submission. Use only your own network and devices, with permission from the device owner.

#### Task 1 — Prove the laptop and phone are on the same LAN

Connect both your laptop and phone to the same home Wi-Fi network. Create `kirana_ho_lan_members.txt` and record for each device:

- Device name (for example, Laptop or Phone)
- IP address
- Subnet mask or prefix length
- Default gateway

On Windows, use `ipconfig` or `ipconfig /all` and identify the active Wi-Fi adapter. On a phone, open the details page for the connected Wi-Fi network and read its IP address, subnet/prefix and gateway fields. Menu names vary by phone model and operating-system version.

**Required check:** The laptop and phone must show the same default gateway while connected to the same home Wi-Fi. Their IP addresses should be in the same subnet, based on the recorded subnet mask or prefix. If the gateway differs, check that both devices are connected to the same network and that you are reading the active interface; do not invent or alter values to make them match.

Use this structure (replace the examples with your actual observations; do not submit example values as real results):

```text
Scenario: Patel Kirana Mart — Head Office Desk (fictional)
Connection: Same home Wi-Fi

Laptop
IP address:
Subnet mask / prefix length:
Default gateway:

Phone
IP address:
Subnet mask / prefix length:
Default gateway:

Same default gateway on both devices: Yes / No
```

#### Task 2 — Capture the laptop's ARP neighbour table

With the laptop connected to the same home Wi-Fi:

1. Open two websites in your browser to generate normal network activity.
2. Open Command Prompt or PowerShell on Windows.
3. Run `arp -a` and save or copy the output into `kirana_ho_arp.txt`. On macOS, use `arp -a`; on Linux, use `ip neigh`.
4. Find the entry whose IP address matches the laptop's default gateway recorded in Task 1.
5. Add a `<--` note to that gateway entry in your saved text file.

Ignore multicast entries beginning with `224.` or `239.` and the broadcast address ending in `.255`, as specified in this exercise. Do not assume every remaining entry is a separate physical device: neighbour tables can contain stale or temporary entries, and an ARP table shows local IPv4 address-to-link-layer address mappings rather than a list of every website visited.

Example annotation format only:

```text
<gateway-IP>    <gateway-MAC-address>    dynamic    <-- Default gateway
```

Replace the placeholders with the actual gateway IP and hardware address from your own output. If the gateway entry is missing, generate normal local network traffic and inspect the table again; do not fabricate an entry.

#### Task 3 — Compare the gateway MAC address with the router label

Create `gateway_mac_match.txt`. Record the gateway hardware address shown for the default-gateway IP in `kirana_ho_arp.txt`, then compare it with the relevant MAC address printed on your router's physical label.

- Check the label carefully; a router may print separate LAN, WAN, Wi-Fi or other hardware addresses.
- Compare the first three hexadecimal pairs (the OUI/vendor prefix) as the assignment hint describes. This can help identify the manufacturer, but it does not prove that two full MAC addresses are identical.
- If the router label lists multiple addresses and it is unclear which one corresponds to the LAN interface, record that uncertainty rather than claiming a match.
- Save a cropped photo of the relevant label as `router_label.jpg`.
- Before saving, cover or permanently redact the Wi-Fi password, serial number, QR codes and any other credentials or unique identifiers. Do not upload an unredacted label photo.

Use this structure:

```text
Scenario: Patel Kirana Mart — Head Office Desk (fictional)
Gateway IP:
Gateway MAC from ARP table:
MAC address from router label:
First three hexadecimal pairs match: Yes / No
Full MAC addresses match: Yes / No / Unable to confirm
Notes:
Photo: router_label.jpg
```

Do not claim a full match based only on the first three pairs. If the addresses differ, they may refer to different router interfaces; note what you observed.

#### Task 4 — Record router LED and port activity

Create `router_led_activity_log.csv` with these exact columns:

```csv
led_or_port,idle_state,busy_state
```

Add one row for every LED on the router's front panel and every port on its back. Use the printed name or label for each item.

- **Idle state:** Observe and record the indicator state when the laptop is not actively playing a video.
- **Busy state:** Play a video on your laptop and observe the indicators again. Record what you actually see, such as off, steady, blinking or the visible colour.
- If a port has no separate indicator, record `No separate LED observed` rather than guessing.
- If an LED's meaning is unknown, record its observed state without assigning a meaning. LED colours and blink patterns vary by manufacturer and model.

Do not unplug anything, disconnect a cable, press a button or change a router setting during this task. Do not assume that every blinking light means a fault; activity indicators commonly blink during data transfer.

#### Submission checklist

Submit these four files:

- [ ] `kirana_ho_lan_members.txt`
- [ ] `kirana_ho_arp.txt`
- [ ] `gateway_mac_match.txt`
- [ ] `router_label.jpg` (cropped and sensitive details redacted)
- [ ] `router_led_activity_log.csv`

**Completion status:** Incompleted until all five files are prepared, checked for accuracy and sensitive information, and submitted for review. Adding this assignment to GitHub does not mean the practical work has been completed.



## Day 3: Configuring Basic Network Hardware

**Theory duration:** 30 minutes  
**Practical duration:** 30 minutes  
**Status:** Incompleted

### Theory topics — IP addressing and network configuration

Study these concepts before starting the practical work:

- **IPv4 address:** A 32-bit logical address assigned to a network interface.
- **Subnet mask / prefix length:** Identifies the network portion and host portion of an IPv4 address. For example, `255.255.255.0` is `/24`.
- **Network address:** Identifies the subnet; it is not assigned to an ordinary host.
- **Broadcast address:** The directed IPv4 broadcast address for the subnet; it is not assigned to an ordinary host.
- **Usable host range:** Addresses between the network and broadcast addresses on a conventional IPv4 subnet. Special cases such as /31 and /32 have different rules.
- **Default gateway:** The router address a device uses to reach destinations outside its local subnet.
- **DHCP:** Automatically supplies network configuration such as an IP address, subnet mask, default gateway and DNS servers.
- **Static IP configuration:** Manually sets an address and related network settings. It must be valid for the subnet and must not conflict with another device or the DHCP pool.

A router's sign-in page is not the same as its configuration screen after login. This assignment only asks you to view the sign-in page; do not enter credentials or change router settings.

### Practical assignment — Hotel Sabarmati Residency network configuration

**Scenario:** Prepare basic network setup records for the front desk of the fictional **Hotel Sabarmati Residency**, using your own laptop and home Wi-Fi / phone hotspot as the observation and practice environment.

**Safety constraints:** Do not sign in to your router or change any router setting. For the static-address exercise, change only the laptop's phone-hotspot network adapter, never the home Wi-Fi or Ethernet adapter. Do not proceed with a guessed address. If you cannot confidently identify an unused address in the hotspot subnet, stop and ask for guidance before applying a static configuration. Restore the hotspot adapter to automatic IP and DNS settings at the end. Do not publish passwords, credentials, public IP addresses, or other private information.

#### Task 1 — Create the router default-setup card

Create `hotel_router_default_card.txt` while your laptop is connected to your home Wi-Fi.

1. On Windows, open Command Prompt or PowerShell and run `ipconfig /all`.
2. Under the active Wi-Fi adapter, find and copy these items into the text file:
   - Default Gateway
   - DHCP Enabled
   - DHCP Server
   - Lease Obtained and Lease Expires (the lease lines, if shown)
3. Open a browser and enter the default gateway address in the address bar. If the address does not open, try adding `http://` before the address. Some routers use HTTPS or a different documented management address; do not bypass browser security warnings.
4. Capture the router sign-in page as `router_login_page.png`. The screenshot should show the sign-in page only, not a signed-in configuration page.
5. Do not enter a username or password, attempt default credentials, or change any router setting.

Suggested text-file layout:

```text
Scenario: Hotel Sabarmati Residency — Front Desk (fictional)
Laptop connection: Home Wi-Fi

Default Gateway:
DHCP Enabled:
DHCP Server:
Lease Obtained:
Lease Expires:

Router sign-in page screenshot: router_login_page.png
Accessed sign-in page only: Yes / No
No credentials entered and no settings changed: Yes / No
```

If the gateway page cannot be reached, record that result and the address tested. Do not invent a screenshot or claim that the page opened.

#### Task 2 — Calculate the hotspot IPv4 subnet

Connect your laptop to your own phone's hotspot. Create `hotel_ip_worksheet.txt`.

1. On Windows, run `ipconfig /all` and identify the active hotspot/Wi-Fi adapter. On Linux, use `ip addr` and `ip route`.
2. Record the actual IPv4 address, subnet mask (or prefix length), default gateway and DNS server information shown for that interface.
3. Work out the subnet values from the actual address and mask/prefix. Do not assume that every phone hotspot uses the same subnet size. In particular, do not assume the hotspot is /28; check your own configuration.
4. Show the calculation line by line. For a conventional subnet with prefix lengths /0 through /30:
   - Network address = IPv4 address bitwise AND subnet mask.
   - Broadcast address = network address OR the inverse of the subnet mask.
   - Total addresses = (2^{32-prefix}).
   - Usable host addresses = total addresses minus 2.
   - First usable address = network address plus 1.
   - Last usable address = broadcast address minus 1.
   These usable-host rules do not apply unchanged to /31 or /32; if your observed prefix is /31 or /32, stop and note that the ordinary host-range formula is not applicable.

Suggested worksheet layout:

```text
Scenario: Hotel Sabarmati Residency — Laptop on phone hotspot

IPv4 address:
Subnet mask:
Prefix length:
Default gateway:
DNS server(s):

Working:
1. Prefix length and subnet mask:
2. Network address:
3. Broadcast address:
4. Total addresses:
5. Usable host count:
6. First usable address:
7. Last usable address:

Commands used:
Notes:
```

For Windows, you can use the built-in `ipconfig /all` for the observed values. If you want to verify the subnet arithmetic, use a trusted calculator or ask for a step-by-step check; keep your working visible in the worksheet.

#### Task 3 — Temporarily configure a static address on the hotspot adapter

Create `hotel_static_proof.txt`. This task changes the laptop's network configuration temporarily, so follow the checks carefully.

**Before changing anything:**

- Confirm the laptop is connected to your phone's hotspot, not home Wi-Fi or Ethernet.
- Copy the hotspot default gateway and DNS value(s) from Task 2.
- Choose an address inside the calculated usable range. It must not be the network address, broadcast address, gateway address or an address already used by another hotspot client.
- A worksheet calculation alone cannot prove an address is unused. If the phone does not show its DHCP pool, you cannot verify that the candidate is free, or you are unsure how to check, do not guess or apply the static address. Pause and ask for help.
- Do not use an address from a different network or copy a random example from the internet.

**Windows procedure (only after the address is confirmed safe to use):**

1. Open **Settings → Network & internet → Advanced network settings**.
2. Identify the Wi-Fi adapter currently connected to your phone hotspot. Be certain it is the hotspot adapter.
3. Open that adapter's properties and edit its IP assignment. Select **Manual**, enable IPv4, and enter the chosen unused IPv4 address, the exact subnet mask, the hotspot's default gateway, and the gateway as DNS as required by the assignment.
4. Save the settings. Do not change any other adapter.
5. Run `ipconfig /all` and record the hotspot adapter details in `hotel_static_proof.txt`. Confirm that it shows **DHCP Enabled: No**.
6. Open one website to test connectivity. Record whether it loads. If connectivity fails or an address conflict warning appears, restore automatic settings immediately; do not keep trying different guessed addresses.

**Restore automatic configuration immediately after the test:**

1. Return to the same hotspot adapter's IP assignment settings.
2. Set IPv4 address assignment back to **Automatic (DHCP)** and DNS assignment back to automatic.
3. Save, reconnect to the phone hotspot if needed, and run `ipconfig /all` again.
4. Append this new output to `hotel_static_proof.txt`, clearly labelled **After restoring automatic IP and DNS**. Confirm that DHCP is enabled again.

Suggested proof-file layout:

```text
Scenario: Hotel Sabarmati Residency — Laptop on phone hotspot

Static configuration
Adapter name:
Static IPv4 address:
Subnet mask:
Default gateway:
DNS server:
DHCP Enabled:
Website test: Successful / Unsuccessful
Notes:

After restoring automatic IP and DNS
Adapter name:
IPv4 address:
Subnet mask:
Default gateway:
DNS server:
DHCP Enabled:
Automatic IP and DNS restored: Yes / No
```

Do not include unrelated adapter output, public IP details, Wi-Fi passwords or other sensitive information. If the static configuration cannot be safely completed, document why and leave the adapter on automatic settings; an honest incomplete result is better than a fabricated proof.

#### Submission checklist

Submit these four files:

- [ ] `hotel_router_default_card.txt`
- [ ] `router_login_page.png`
- [ ] `hotel_ip_worksheet.txt`
- [ ] `hotel_static_proof.txt` (include both the static proof and the later automatic-configuration output)

**Completion status:** Incompleted until all four files are prepared, checked for accuracy and privacy, and submitted for review. Adding the instructions to GitHub does not mean the practical tasks have been completed.



## Day 4: Network Cable Types and Tools

**Theory duration:** 30 minutes  
**Practical duration:** 30 minutes  
**Status:** Incompleted

### Theory topics — cable types and termination tools

Study the purpose, construction and common uses of these cable types:

- **Twisted-pair Ethernet copper:** Cat5e, Cat6 and Cat6A are common examples. They use four twisted pairs of copper conductors and commonly terminate in 8P8C modular plugs (often called RJ45). Categories differ in supported performance and installation limits.
- **Fiber-optic cable:** Carries data as light through glass or plastic optical fiber. Single-mode and multimode fiber use different optical characteristics and equipment. Connector examples include LC and SC.
- **Coaxial cable:** Uses a central conductor, insulation, shielding and an outer jacket. It may be used for cable internet, television or other RF services.
- **Patch cable:** A short, factory-terminated cable used to connect equipment, such as a router to an ONT or a computer to a switch.

Recognise these tools and their purposes:

- **Cable stripper:** Removes the outer jacket carefully without nicking the conductors.
- **Flush cutter / cable cutter:** Cuts cable and trims conductors evenly.
- **Ethernet crimping tool:** Terminates compatible 8P8C plugs onto suitable twisted-pair cable.
- **Cable tester:** Checks wire-map continuity and can identify opens, shorts, reversals and some miswiring faults. A basic tester does not certify cable performance.
- **Punch-down tool:** Terminates suitable solid copper conductors into compatible keystone jacks or patch panels; it is not used to crimp modular plugs.

For Ethernet pinouts, learn **T568A** and **T568B**. A straight-through cable uses the same standard at both ends. T568B pin order is white/orange, orange, white/green, blue, white/blue, green, white/brown, brown. T568A pin order is white/green, green, white/orange, blue, white/blue, orange, white/brown, brown.

### Practical assignment — Gurukul Coaching Institute cable audit

**Scenario:** Prepare a cable inventory and inspection report for the fictional **Gurukul Coaching Institute**, using cables visible in your own home as the observation environment.

**Safety constraints:**
- Do not unplug, pull, move, sharply bend, crush or otherwise disturb any cable, especially cables currently in use by your family.
- Never look into a fibre connector or fibre end. Do not disconnect fibre equipment or attempt to inspect an optical signal.
- Do not cut, strip or crimp a cable that is in use. For the pinout and test tasks, use only a spare Ethernet patch cable, or the straight-through cable you made in class if you still have it.
- If you do not have a spare cable, stop and ask for an alternative; do not use a live cable.
- Keep photographs free of passwords, serial numbers, QR codes, account details and other sensitive information.

#### Task 1 — Create the cable inventory

Create `gurukul_cable_inventory.csv`.

List every network-related cable you can safely see at home, such as an Ethernet patch cable between the router and ONT, a visible fibre lead, or a coaxial lead. Do not move equipment to see hidden cable sections. If you cannot confidently identify a cable, record it as unknown rather than guessing.

Use these exact columns:

```csv
cable_type,category_or_marking,shielded,connector,joins_what_to_what,tool_to_re-terminate,photo_file
```

Guidance:
- **cable_type:** Ethernet copper, fibre-optic, coaxial or unknown.
- **category_or_marking:** Record visible printing such as Cat5e, Cat6, OS1, OM3 or RG6. If no marking is visible, write `Not visible`.
- **shielded:** Record only what the jacket marking or reliable product label confirms (for example, U/UTP, F/UTP or S/FTP); otherwise write `Unknown`.
- **connector:** Record only what is safely visible, such as 8P8C/RJ45-style, LC, SC, coaxial F-type or unknown.
- **joins_what_to_what:** Describe the two endpoints only when you can identify them without moving the cable.
- **tool_to_re-terminate:** Name the appropriate tool for that cable/connector, or write `Specialist termination required` / `Unknown` if unsure. Do not attempt re-termination.
- **photo_file:** Give each cable its own photo filename, for example `cable_01.jpg`.

Take one clear photo per cable, where practical, without unplugging, pulling or bending it. If a cable is hidden or cannot be photographed safely, state that in the CSV and do not force access.

#### Task 2 — Record the pinout of one spare Ethernet cable

Create `gurukul_pinout_record.csv` for one spare Ethernet cable. Use the straight-through cable you crimped in class if you kept it; otherwise use a spare patch cable at home. Never unplug a cable that your family is using.

Use these exact columns:

```csv
cable_id,end,pin_1,pin_2,pin_3,pin_4,pin_5,pin_6,pin_7,pin_8,standard,photo_file
```

1. Give the cable a simple ID, such as `spare_ethernet_01`.
2. Inspect both plugs without opening or damaging them. Use your phone torch to help see the conductor colours through a clear plug, if needed.
3. View both ends from the same orientation: hold each plug with the gold contacts facing you and the clip on the same side for both observations. Keep the pin numbering orientation consistent; pin 1 is the leftmost contact when viewed with the contacts facing you and the clip away from you.
4. Record the wire colour at pins 1 through 8 for **End A** and **End B**.
5. Record whether each end follows T568A, T568B or Other. If the colours are unclear, record `Unable to confirm` rather than guessing.
6. Take two photos, one of each plug, and name them `gurukul_plug_end_a.jpg` and `gurukul_plug_end_b.jpg`.

A straight-through cable should have the same pinout standard and corresponding conductor order at both ends. Do not assume it is straight-through just because it looks like a normal patch cable; use your recorded observations.

#### Task 3 — Create the cable test report

Create `gurukul_cable_test_report.csv` for the **same spare cable** used in Task 2.

Use these exact columns:

```csv
cable_id,check,result,observation
```

Add one row for each check below. Use `Pass`, `Fail` or `Unable to verify` in the result column, and describe what you actually observed.

1. **Jacket damage:** Check for visible cuts, splits, crushing, kinks or exposed inner layers. Do not bend the cable to look for damage.
2. **Plug clip intact:** Check that both plug retaining clips are present and not visibly broken. Do not force a plug into a port.
3. **Wires reach plug end:** Through each clear plug, check whether all eight conductors appear fully inserted up to the front of the plug. If the plug is opaque or unclear, use `Unable to verify`.
4. **Measured length against printed length:** Record the cable's measured length and compare it with the length printed on the jacket or label, if present. Do not stretch or pull the cable to measure it. If there is no printed length, record `No printed length` and mark the comparison `Unable to verify`. Do not invent a printed value.
5. **Pinout equal on both ends:** Compare End A and End B in your pinout record. The same standard and corresponding wire colours should appear in the same pin positions for a straight-through cable.

Add a final row with `check=Overall verdict`. Mark it `Pass` only if all required checks are verified and pass; mark it `Fail` if a verified check fails; otherwise use `Unable to verify` and explain what is missing. This is a visual inspection unless you have access to a suitable cable tester; do not claim electrical certification or a successful tester result unless you actually performed that test.

#### Submission checklist

Submit these three CSV files:

- [ ] `gurukul_cable_inventory.csv`
- [ ] `gurukul_pinout_record.csv`
- [ ] `gurukul_cable_test_report.csv`

Also include the supporting photographs:

- [ ] One photo per cable listed in the inventory, where safe and practical
- [ ] `gurukul_plug_end_a.jpg`
- [ ] `gurukul_plug_end_b.jpg`

**Completion status:** Incompleted until the records and supporting photographs are prepared and reviewed for accuracy and privacy. Adding the assignment to GitHub does not mean the cable has been crimped, inspected or tested.


## Day 5: Network Testing Practical

**Practical duration:** 1 hour

### Learning objectives

Practise basic connectivity testing with `ping`, name resolution checks with `nslookup`, and route inspection with `tracert` / `traceroute`. Learn to distinguish local network reachability, internet connectivity and DNS resolution.

### Practical assignment — Shreeji Pharmacy billing PC

**Scenario:** Treat your Windows 11 laptop as the billing PC at the fictional **Shreeji Pharmacy** outlet. Use your own home Wi-Fi and your own phone hotspot as the test environments.

**Safety and accuracy constraints:**
- Do not change, reset or sign in to your home router. The deliberate fault in Task 2 is created only by switching mobile data off on your own phone.
- Do not change IP settings, firewall rules, DNS settings or other network configuration for this exercise.
- The address `192.0.2.1` belongs to a documentation-only TEST-NET range. It is expected not to reply on the public internet, but record the actual result; never claim it failed if it unexpectedly replies.
- A gateway ping is expected to work on a functioning local hotspot, but local firewall or device behaviour can affect replies. Record what happens rather than altering settings to force a result.
- With mobile data disabled, the laptop may still reach the phone hotspot gateway, while internet access and DNS resolution may fail. DNS caching, captive portals and phone behaviour can affect exact results; document actual observations.
- Traceroute hops may show timeouts (`*`) because routers can filter or deprioritise probe responses. A missing hop does not by itself prove the route is broken. The first visible responding hop may not always be the gateway if the gateway does not answer trace probes.
- Keep private information out of the report. Redact public IP addresses, device identifiers and unrelated adapter details before sharing.

#### Task 1 — Build the home Wi-Fi ping ladder

On home Wi-Fi, create `pharmacy_ping_ladder.txt`.

For each target below, run exactly four ping requests. On Windows use `ping -n 4 TARGET`; on Linux or macOS use `ping -c 4 TARGET`.

1. Loopback: `127.0.0.1`
2. Your laptop's own active Wi-Fi IPv4 address (find it using `ipconfig`)
3. Your active Wi-Fi default gateway (find it using `ipconfig`)
4. Hostname: `example.com`
5. Documentation-only test address: `192.0.2.1`

**Required format:** Put the exact command on a line immediately above its complete output. Label each test clearly. Do not replace the output with only Pass/Fail; retain packet counts, loss and response details.

Example structure (placeholders only — replace with your own commands and outputs):

```text
Scenario: Shreeji Pharmacy — billing PC (fictional)
Network: Home Wi-Fi
Date/time:

Test 1 — Loopback
Command: ping -n 4 127.0.0.1
[Paste actual command output here]

Test 2 — Laptop's own Wi-Fi IPv4 address
Command: ping -n 4 <your-own-wifi-ip>
[Paste actual command output here]

Test 3 — Default gateway
Command: ping -n 4 <your-default-gateway>
[Paste actual command output here]

Test 4 — Hostname
Command: ping -n 4 example.com
[Paste actual command output here]

Test 5 — Documentation-only address
Command: ping -n 4 192.0.2.1
[Paste actual command output here]

Summary:
- Loopback:
- Own IP:
- Gateway:
- example.com:
- 192.0.2.1:
Notes:
```

Do not guess your own IP or gateway. Use the values belonging to the active Wi-Fi adapter, not a disconnected adapter, VPN or virtual interface. The hostname ping tests both name resolution and ICMP reachability; if it fails, use Task 2's `nslookup` and note that ping alone cannot distinguish DNS failure from ICMP filtering.

#### Task 2 — Troubleshoot the phone-hotspot internet fault

Create `pharmacy_fault_log.txt`.

1. Connect your laptop to your own phone's hotspot. Confirm the active Wi-Fi adapter and record its default gateway using `ipconfig`.
2. On your phone, switch **mobile data off**. Leave the hotspot enabled so the laptop remains connected to the phone's local hotspot network.
3. On the laptop, run a four-packet ping to the hotspot default gateway. Save the exact command and output. This is expected to succeed if the local hotspot path is working.
4. Run a four-packet ping to `example.com` and save the exact command and output. It is expected to fail when the phone has no upstream mobile internet, but record the actual result.
5. Run `nslookup example.com` and save the command and complete output. Record whether a DNS server responds and whether an address is returned. DNS may behave differently depending on phone and operating-system caching.
6. Turn mobile data back on. Wait for the phone to regain internet connectivity.
7. Run `ping -n 4 example.com` again and append the command and output. If it does not succeed, record that result and investigate only after the required evidence is captured.

Suggested log structure:

```text
Scenario: Shreeji Pharmacy — billing PC (fictional)
Network: Phone hotspot

Phase A — Mobile data OFF
Laptop IPv4 address:
Hotspot default gateway:
Phone hotspot remained enabled: Yes / No
Phone mobile data: Off

Gateway test
Command: ping -n 4 <hotspot-default-gateway>
[Paste actual output]

Internet hostname test
Command: ping -n 4 example.com
[Paste actual output]

DNS lookup
Command: nslookup example.com
[Paste actual output]

Phase B — Mobile data restored
Phone mobile data: On

Internet hostname retest
Command: ping -n 4 example.com
[Paste actual output]

Findings:
- Could the laptop reach the local hotspot gateway?
- Did the hostname resolve while mobile data was off?
- Did internet connectivity return after mobile data was restored?
- Any unexpected behaviour or limitations:
```

**Important:** Do not touch the home router. If switching mobile data off also disables the hotspot on your phone, record that behaviour and stop; do not change unrelated settings to force the scenario.

#### Task 3 — Compare the network paths

Create `pharmacy_path_compare.txt`.

**A. Home Wi-Fi**
1. Connect the laptop to home Wi-Fi.
2. Run `ipconfig` and record the default gateway for the active Wi-Fi adapter.
3. Run `tracert -d example.com` on Windows. On Linux/macOS, run `traceroute -n example.com`.
4. Save the exact command and complete output.

**B. Phone hotspot**
1. Connect the laptop to your phone hotspot and ensure mobile data is on.
2. Run `ipconfig` again and record the default gateway for the active hotspot Wi-Fi adapter.
3. Run the same path-trace command and save its complete output.

For each network, compare the first responding hop with the default gateway recorded for that same network. The assignment expects the first hop to be the gateway, but some gateways do not answer traceroute probes; if the first visible hop differs or the first hop times out, record it honestly and explain that the gateway may filter TTL-expired responses. Do not edit the output or claim a match that is not shown. The `-d` / `-n` option disables hostname lookups so the trace displays numeric addresses.

Suggested report structure:

```text
Scenario: Shreeji Pharmacy — billing PC (fictional)

Home Wi-Fi
Default gateway from ipconfig:
Command: tracert -d example.com
[Paste complete output]

Phone hotspot
Default gateway from ipconfig:
Command: tracert -d example.com
[Paste complete output]

Comparison
Home Wi-Fi first responding hop:
Home Wi-Fi first hop equals recorded gateway: Yes / No / Unable to confirm

Hotspot first responding hop:
Hotspot first hop equals recorded gateway: Yes / No / Unable to confirm

Differences observed:
Timeouts or filtered hops:
Conclusion:
```

#### Submission checklist

Submit these three files:

- [ ] `pharmacy_ping_ladder.txt`
- [ ] `pharmacy_fault_log.txt`
- [ ] `pharmacy_path_compare.txt`

**Review standard:** The report must contain the actual commands and outputs, the mobile-data-off and mobile-data-restored observations, and both path traces. Do not fabricate expected successes or failures. A result that differs from the expected behaviour is useful troubleshooting evidence when clearly documented.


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
