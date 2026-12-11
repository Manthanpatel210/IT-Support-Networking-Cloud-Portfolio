# Day 1: Introduction to Networking Hardware

**Track:** Cloud Computing  
**Lesson type:** Theory  
**Planned duration:** 60 minutes  
**Status:** Not started

## Learning objective

Understand the purpose of common networking devices and the role each one plays when connecting a home, office, or cloud-connected network to other networks and the internet.

## 60-minute study plan

| Time | Topic |
|---:|---|
| 10 min | Modems: what they do and how an internet connection reaches a location |
| 10 min | Routers: connecting different networks and forwarding traffic using IP addresses |
| 10 min | Switches: connecting devices inside a local area network (LAN) |
| 10 min | Wireless access points: providing Wi-Fi access to a wired network |
| 10 min | Network cables: Ethernet cable basics and common connector types |
| 10 min | Review: compare the devices and answer the knowledge-check questions |

## 1. Modem

A **modem** (modulator-demodulator) connects a customer network to an internet service provider (ISP) over the provider's access technology. The exact device and connection depend on the service, such as cable, DSL, or fibre. Fibre services may use an optical network terminal (ONT) rather than a traditional modem.

**Remember:** A modem or ONT provides the access link; it does not necessarily perform all routing and Wi-Fi functions.

## 2. Router

A **router** connects different IP networks and forwards packets between them. In a typical home or small office, the router commonly acts as the gateway between the local network and the internet. It may also provide NAT, DHCP, firewall features, and Wi-Fi when these functions are built into the same device.

**Remember:** Routers make forwarding decisions using IP addresses and routing information.

## 3. Network switch

A **network switch** connects wired devices within a local area network (LAN). It learns device MAC addresses and forwards Ethernet frames to the appropriate switch port.

**Remember:** A typical Layer 2 switch forwards frames using MAC addresses. Managed switches can also support features such as VLANs, monitoring, and access controls.

## 4. Wireless access point (AP)

A **wireless access point** allows Wi-Fi devices to connect to a wired LAN. It bridges wireless clients onto the network. An access point is not automatically a router; in many business networks, routing is handled by a separate router or firewall.

**Remember:** An AP provides wireless network access; a router connects networks.

## 5. Network cables

Common wired network media include:

- **Twisted-pair Ethernet:** Common in offices and homes; often uses an RJ45-style 8P8C connector.
- **Fibre-optic cable:** Uses light to carry data; useful for high bandwidth and longer distances.
- **Coaxial cable:** Used by some cable internet services and other communications systems.

Cable category, distance, installation quality, and the equipment ports determine supported Ethernet speeds. Do not assume every cable supports every speed.

## Quick comparison

| Device or medium | Main purpose | Key concept |
|---|---|---|
| Modem / ONT | Provides the ISP access connection | Access link |
| Router | Connects IP networks | IP addresses and routes |
| Switch | Connects wired devices in a LAN | MAC addresses and frames |
| Wireless AP | Connects Wi-Fi clients to a LAN | Wireless access / bridging |
| Ethernet cable | Carries data over copper | Twisted pairs |
| Fibre cable | Carries data using light | Optical transmission |
| Coaxial cable | Carries signals over coaxial media | Cable access |

## Basic network flow

A simplified home network may look like this:

`Internet / ISP → Modem or ONT → Router → Switch → Wired devices`

A wireless access point can connect to the switch or router to provide Wi-Fi:

`Router / Switch → Wireless AP → Wi-Fi devices`

Some home devices combine the modem or ONT interface, router, switch ports, and wireless access point in one unit.

## Knowledge check

Answer these in your own words after studying:

1. What is the main purpose of a modem or ONT?
2. What is the difference between a router and a switch?
3. Which address type does a typical Layer 2 switch use when forwarding Ethernet frames?
4. What does a wireless access point provide?
5. Name two types of network cable or media and one use for each.
6. Can one home device combine router, switch, and Wi-Fi access point functions?
7. Why might a business network use separate routers, switches, and access points?

## Notes and evidence

Add your own notes below after completing the theory lesson.

- **Key concepts learned:**
- **New terminology:**
- **Questions I found difficult:**
- **Real-world examples:**
- **Knowledge-check score:**

## Security and safety notes

- Use approved network equipment and authorised networks only.
- Change default administrator credentials when configuring equipment.
- Use strong Wi-Fi security and a unique network password.
- Do not share public IP addresses, Wi-Fi passwords, router admin details, or other sensitive configuration information in screenshots or GitHub documentation.

## Completion criteria

Mark this lesson **Completed** only after studying the topics and answering the knowledge-check questions. This file is a study record, not evidence of a certification or completed hands-on lab.
