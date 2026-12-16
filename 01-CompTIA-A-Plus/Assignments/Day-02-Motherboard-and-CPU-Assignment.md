# Day 2 Assignment — Motherboard and CPU Compatibility

**CompTIA A+ section:** Hardware and Components Basics  
**Study time:** 30 minutes theory + 30 minutes practical  
**Assignment status:** Not yet verified — complete the tasks and submit real evidence.

> Continue using your own `pc_hardware_passport` folder from Day 1. If you did not complete Day 1, create the folder first. Do not open your PC, remove components, change firmware settings, install drivers or install diagnostic tools for this assignment. Record unknown information as `unknown`; never guess.

## Learning objectives

- Identify motherboard manufacturer, model, form factor, chipset and BIOS/UEFI version.
- Understand CPU socket compatibility and distinguish socket fit from actual board support.
- Identify RAM, M.2, SATA and PCIe slots/ports using software and official documentation.
- Understand the chipset's role in connecting platform devices.

## Task 1 — Create your motherboard board card

Create `pc_hardware_passport/day2_board_card.txt`.

Include these fields:

- Motherboard manufacturer and model.
- Form factor (for example ATX, microATX, Mini-ITX, or laptop-specific design).
- Chipset name.
- BIOS/UEFI version and release date.

### Windows — PowerShell

Run and record each command followed by its actual output:

```powershell
Get-CimInstance Win32_BaseBoard | Format-List Manufacturer,Product,Version
Get-CimInstance Win32_BIOS | Format-List Manufacturer,SMBIOSBIOSVersion,ReleaseDate
Get-CimInstance Win32_Processor | Format-List Name,SocketDesignation
```

### Linux — Terminal

```bash
sudo dmidecode -t baseboard -t bios
sudo dmidecode -t processor
```

Use the computer or motherboard manufacturer's public support page/manual to verify the chipset and form factor. Cite the exact product page/manual title or URL in the text file. Laptop boards may use a proprietary layout rather than a retail ATX form factor; record the manufacturer's description or `laptop-specific / proprietary` if that is what the documentation supports. Do not open the computer.

**Evidence:** `day2_board_card.txt`

## Task 2 — Build a CPU socket compatibility comparison

Create `pc_hardware_passport/cpu_socket_check.csv` with exactly three data rows and this header:

```csv
cpu_model,socket,cores,threads,base_clock,fits_your_board
```

Include:

1. Your own installed CPU.
2. Another CPU from the same manufacturer that uses the same socket.
3. A CPU from that manufacturer that uses a different socket.

Use the CPU manufacturer's official product pages for model, socket, core count, thread count and base clock. Use your board card and the manufacturer's motherboard CPU-support list to decide whether a CPU is supported. A matching socket alone does not prove compatibility; chipset, BIOS and board support matter.

For Windows, the `SocketDesignation` field can be read with:

```powershell
Get-CimInstance Win32_Processor | Select-Object Name,SocketDesignation,NumberOfCores,NumberOfLogicalProcessors,MaxClockSpeed
```

For Linux, inspect:

```bash
sudo dmidecode -t processor
```

**Important laptop rule:** If your laptop CPU is soldered, enter `soldered` as the socket and enter `no` in `fits_your_board` for both comparison CPUs. Do not claim that another processor is upgrade-compatible just because it shares a family name.

Use `yes` or `no` only in the final column. If reliable socket information is unavailable, explain the limitation in a note below the CSV data rather than inventing a value; keep the required three data rows.

**Evidence:** `cpu_socket_check.csv`

## Task 3 — Map motherboard slot and port usage

Create `pc_hardware_passport/slot_usage_map.txt`.

Identify every slot/port documented for your exact board or system:

- RAM slots.
- M.2 slots.
- SATA ports.
- PCIe expansion slots.

For each item, record:

- Slot/port type and total count documented.
- Used, free or unknown status.
- Evidence source (operating-system output or exact page/section of the manufacturer's manual).
- Any limitation, such as a laptop slot being inaccessible to software inspection.

Useful Windows commands:

```powershell
Get-CimInstance Win32_PhysicalMemory | Select-Object DeviceLocator,Capacity,Manufacturer,PartNumber,Speed
Get-PhysicalDisk | Select-Object FriendlyName,BusType,MediaType,Size
```

Task Manager → Performance → Memory may also show `Slots used`, but it does not necessarily identify every physical slot or prove the board's total slot count.

Useful Linux commands:

```bash
sudo dmidecode -t memory
lsblk -o NAME,MODEL,SIZE,TRAN
lspci -nn
```

Use the exact manufacturer's manual to establish the number and type of physical slots/ports. Software may not reveal whether an unpopulated M.2 or PCIe slot exists. Mark it `unknown` if neither the manual nor software confirms its state. Do not open a sealed laptop or remove covers/components to inspect slots.

**Evidence:** `slot_usage_map.txt`

## Task 4 — Identify chipset-connected devices

Create `pc_hardware_passport/chipset_devices.txt`.

List at least five relevant platform devices or controllers, such as:

- USB controller.
- SATA controller or storage controller.
- NVMe/PCIe storage connection (where applicable).
- Ethernet/LAN controller.
- Audio controller.
- SMBus controller.

For each entry, record:

1. Device/controller name as actually reported.
2. Bus or interface it serves (for example USB, SATA, PCIe, SMBus, or audio).
3. Evidence from the operating system.
4. Whether the device is confirmed as chipset-connected, CPU-connected, or connection path unknown.

Windows:

```powershell
Get-PnpDevice -PresentOnly | Select-Object Class,FriendlyName
```

Linux:

```bash
lspci -nn
```

Use the manufacturer's block diagram, platform specification or board manual to establish whether a controller is handled by the chipset or directly by the CPU. Do not assume every controller is chipset-connected: modern CPUs commonly provide some PCIe lanes and memory-control functions directly. If the exact path cannot be confirmed, write `connection path unknown`.

Do not install or update any drivers or driver tools.

**Evidence:** `chipset_devices.txt`

## Submission checklist

- [ ] `day2_board_card.txt` contains board details, BIOS/UEFI information and official documentation reference.
- [ ] `cpu_socket_check.csv` contains one header and exactly three CPU rows.
- [ ] `slot_usage_map.txt` accounts for RAM, M.2, SATA and PCIe slots/ports, using `unknown` where needed.
- [ ] `chipset_devices.txt` lists at least five devices and distinguishes confirmed chipset paths from unknown paths.
- [ ] All four Day 2 files are saved inside `pc_hardware_passport`.
- [ ] No computer was opened, no components were removed, no settings or firmware were changed, and no tools/drivers were installed.
- [ ] Sensitive identifiers are redacted before public submission.

## Completion record

**Status:** Not yet verified  
**Date completed:** _Add only after the evidence is complete and reviewed._  
**Evidence review:** _Do not mark complete until all four files have been checked._

The assignment being listed in the portfolio does not mean it has already been performed.
