# CompTIA A+ — Hardware and Components Basics

**Course section:** CompTIA A+  
**Module:** Hardware and Components Basics — Understanding Hardware and Its Components  
**Progress:** Learning / review questions documented  
**Source:** Questions supplied by the learner. The answers below are study guidance, not a claim of exam completion or certification.

## Visual study aid

![Desktop PC hardware map](images/pc-hardware-map.svg)

---

## Day 1 — Overview of Hardware Components

**Study time:** 1 hour

### Theory

Study the purpose and basic operation of these core PC components:

- **Motherboard:** The main circuit board that connects the computer's components and provides communication pathways.
- **CPU:** Executes instructions and performs general-purpose processing.
- **RAM:** Provides fast, temporary working memory for the operating system and active applications.
- **GPU:** Processes graphics and parallel workloads; it may be integrated or a separate graphics card.
- **Storage:** HDDs use magnetic spinning disks, while SSDs use flash memory. SSDs may use SATA or PCIe/NVMe interfaces.

Understand why each component matters, how the components work together, and how to identify their actual make and model on a computer.

### Practical assignment — PC Hardware Passport

Create a folder named `pc_hardware_passport` on your own PC or laptop and complete the four practical tasks in the linked assignment:

1. **Hardware specification report:** Save `day1_specs.txt` with each built-in operating-system command followed by its actual output. Record the CPU model and core count, total RAM, every drive's model and size, GPU name, and motherboard manufacturer and model.
2. **File-save journey diagram:** Create an original `file_save_journey.png` for a fictional Ahmedabad CA firm. Trace opening, editing and saving a 20 MB Excel workbook through the CPU, RAM, storage, motherboard and display. Label every arrow and use the real hardware model names from your report.
3. **Idle and workload readings:** Save `idle_reading.png` and `load_reading.png` from Task Manager's Performance tab on Windows, showing CPU, Memory, Disk and GPU. For the workload reading, use 15 browser tabs and one 1080p video. Linux users submit the specified `top` and `free -h` outputs as text files instead.
4. **Six-component inventory:** Create `component_inventory.csv` with exactly six data rows: motherboard, CPU, RAM, storage, GPU and power source. Include the component, make/model, key specification and whether it is user-replaceable.

**Important:** Use only tools already available in your operating system; install nothing. Record real observations, do not invent specifications or readings, check replaceability against the computer manufacturer's documentation, and never open a PSU or power adapter.

**Full instructions, commands, evidence requirements and submission checklist:** [Day 1 — Hardware Components Passport](Assignments/Day-01-Hardware-Components-Assignment.md).

## Day 2 — Motherboard and CPU

**Study time:** 30 minutes theory + 30 minutes practical

### Theory — 30 minutes

Study:

- **Motherboard types and form factors:** ATX, microATX, Mini-ITX and proprietary laptop boards. Form factor affects physical size, mounting, expansion and case compatibility.
- **CPU socket compatibility:** The CPU socket must match the board, but socket fit alone is not enough. Check the exact board's CPU support list, chipset and required BIOS/UEFI version.
- **CPU functions:** The CPU fetches, decodes and executes instructions, performs calculations and coordinates processing tasks. Learn cores, threads, base clock and boost behaviour.
- **Chipset functions:** The chipset provides or manages platform I/O such as additional USB, SATA and PCIe connectivity. Some controllers and PCIe lanes are integrated into the CPU, so not every device connects through the chipset.

### Practical — 30 minutes

Continue in your `pc_hardware_passport` folder and complete these four tasks:

1. **Motherboard board card:** Create `day2_board_card.txt` with manufacturer/model, form factor, chipset, BIOS/UEFI version and date. Use built-in OS commands and the manufacturer's public support page/manual. Do not open the PC.
2. **CPU socket check:** Create `cpu_socket_check.csv` with exactly three CPU rows: your own CPU, another same-manufacturer CPU using the same socket, and one using a different socket. Include socket, cores, threads, base clock and whether it fits your board. Confirm support using official product and board CPU-support pages.
3. **Slot usage map:** Create `slot_usage_map.txt` covering every RAM slot, M.2 slot, SATA port and PCIe slot, marking used, free or unknown with evidence. Do not open a sealed laptop; use `unknown` when the evidence cannot establish the answer.
4. **Chipset device list:** Create `chipset_devices.txt` with at least five devices/controllers and the bus each serves. Verify the connection path from official documentation; record `connection path unknown` when it cannot be established.

**Safety:** Use only built-in OS tools and public manufacturer documentation. Do not install drivers/tools, change BIOS settings, open the PC or remove components. Never infer compatibility from socket type alone.

**Full commands, CSV format, evidence rules and submission checklist:** [Day 2 — Motherboard and CPU Assignment](Assignments/Day-02-Motherboard-and-CPU-Assignment.md).

## Day 3 — RAM and Storage

**Study time:** 30 minutes theory + 30 minutes practical

### Theory — 30 minutes

Study the differences between RAM generations and storage technologies:

- **DDR3, DDR4 and DDR5 RAM:** Compare their physical notch positions, supported speeds, voltage and architecture. They are not interchangeable; the motherboard and CPU must support the memory generation.
- **HDD:** Uses magnetic spinning platters and moving read/write heads. It is generally slower but can offer economical high-capacity storage.
- **SATA SSD:** Uses flash memory and connects through the SATA interface. It is generally much faster and has lower access latency than an HDD.
- **NVMe SSD:** Uses the NVMe protocol over PCIe, commonly in an M.2 form factor. M.2 is a form factor, not proof that a drive is NVMe; M.2 drives can also use SATA.
- **RAM versus storage:** RAM is temporary working memory; storage retains files when the computer is powered off.

### Practical — 30 minutes

Continue using your `pc_hardware_passport` folder. Treat your own PC as the billing PC of a fictional three-branch kirana chain that you name. Complete and save these four evidence files:

1. **RAM report — `day3_ram_report.txt`:** List each detected RAM module's capacity, DDR generation, rated speed and slot label. Include the number of memory slots used out of the total detected slots. Use the operating system's reported information, not a physical label. If the OS reports an unknown memory type or speed, record it as unknown rather than guessing.
   - Windows PowerShell: `Get-CimInstance Win32_PhysicalMemory | Select-Object DeviceLocator,Capacity,SMBIOSMemoryType,Speed,ConfiguredClockSpeed`. SMBIOS memory type values include 24 = DDR3, 26 = DDR4 and 34 = DDR5.
   - Linux: `sudo dmidecode -t memory`. Review the populated device entries and their Type, Size, Speed and Locator fields.
2. **Storage report — `day3_storage_report.txt`:** List every detected drive with its model, capacity, media type (HDD or SSD), interface (SATA or NVMe) and health status. If a field is reported as `Unspecified`, cross-check the exact model against the manufacturer's public specification page and document the source. Do not guess health status or interface.
   - Windows PowerShell: `Get-PhysicalDisk | Select-Object FriendlyName,MediaType,BusType,Size,HealthStatus`. If the result is incomplete, use the drive model in Device Manager or another built-in view and the manufacturer's documentation.
   - Linux: `lsblk -d -o NAME,MODEL,SIZE,ROTA,TRAN`. ROTA 1 generally indicates a rotational drive; ROTA 0 generally indicates non-rotational storage. Use the model's official specification to distinguish SATA SSD from NVMe where the transport field is unclear. Linux's `lsblk` output alone does not provide a reliable drive health assessment; record health as unavailable unless a built-in/vendor-supported status is available.
3. **Storage speed evidence — `storage_speed_proof.txt`:** Create a 1 GB test file, copy it on the same drive, record the elapsed time and calculate the approximate rate using **1,024 MB ÷ seconds = MB/s**. Record the exact command, source/destination paths, elapsed time and calculation. Keep at least 3 GB free before starting, save your work first, and delete both test files afterwards.
   - Windows (PowerShell running as Administrator to create the file): `fsutil file createnew test1gb.bin 1073741824`; then time a copy with `Measure-Command { Copy-Item .\test1gb.bin .\test1gb-copy.bin }`.
   - Linux: `dd if=/dev/zero of=test1gb.bin bs=1M count=1024 oflag=direct`; then time `cp test1gb.bin test1gb-copy.bin`.
   - **Interpretation:** This is a simple local copy exercise, not a certified benchmark. Copying on the same drive can be affected by file-system caching, write caching, copy-on-write/reflink behaviour and background activity. Report the observed result and these limitations; do not present it as the drive's guaranteed or sustained manufacturer speed. If the command fails or the system becomes slow, stop and record the issue rather than repeatedly running it.
4. **Memory pressure evidence — `ram_pressure_proof.txt`:** Record memory readings once at idle and again during normal browser use when memory use is above 80%, if your computer can safely reach that level. Save work first, open tabs gradually and stop immediately if the PC slows down, becomes unstable or starts swapping heavily. Do not force the machine to reach 80% if doing so would risk losing work.
   - Windows PowerShell: `Get-Counter '\Memory\Available MBytes','\Memory\Pages/sec' -SampleInterval 2 -MaxSamples 5`. Record the timestamp and whether the readings were idle or under workload.
   - Linux: `vmstat -S M 2 5`. Record the relevant memory and swap columns; sustained non-zero `si` or `so` values indicate swap activity during the sample.

### Safe hardware handling

The practical topic includes removing and reinstalling RAM and storage drives, but do this only if you have a desktop or serviceable device, the manufacturer's instructions permit it, and you are confident working inside it. Shut down fully, disconnect AC power and peripherals, follow the manufacturer's battery-disconnection guidance for laptops, use ESD precautions, and handle modules/drives by their edges. Never force a component or open a sealed device. If you are not trained or the device is under warranty, use a labelled diagram or supervised demonstration instead and document that the physical removal/reinstallation was not performed. Never open a power supply.

**Submission:** Keep all four Day 3 files inside `pc_hardware_passport`. Include the fictional kirana chain name and branch context in the RAM report. Do not include passwords, serial numbers or other sensitive identifiers in public evidence.

**Completion status:** Not completed until the actual reports and evidence are produced and reviewed.

---

## Day 4 — GPUs and Cooling Systems

**Study time:** 30 minutes theory + 30 minutes practical

### Theory — 30 minutes

Study the fundamentals of graphics hardware and PC cooling:

- **GPU (Graphics Processing Unit):** Handles graphics rendering and highly parallel workloads. Graphics may be integrated into the CPU/package or provided by a dedicated graphics card.
- **Integrated GPU:** Shares system memory in many designs and is commonly sufficient for desktop use, video playback and lighter graphics workloads.
- **Dedicated GPU:** A separate graphics processor/card, commonly with its own video memory (VRAM). Check the exact GPU model and manufacturer's specifications rather than estimating VRAM from a generic Windows field.
- **GPU utilisation and memory:** Utilisation varies by engine, such as 3D, Video Decode or Compute. GPU memory use is distinct from overall GPU utilisation.
- **Air cooling:** Fans move air through heatsinks and the case. Correct intake and exhaust paths help remove heat.
- **Liquid cooling:** A pump circulates coolant between a component cold plate and a radiator. Radiator fans then transfer heat to the surrounding air. A sealed all-in-one cooler still uses fans and airflow.
- **Thermal performance:** CPU/GPU clocks can change with workload, power limits and temperature. A single clock reading is not proof of sustained performance or a cooling fault.

### Practical — 30 minutes

Treat your own PC as the design workstation of a fictional Surat textile studio that you name. Continue using the `pc_hardware_passport` folder and prepare these four evidence files:

1. **GPU report — `day4_gpu_report.txt`:** Record each detected GPU's exact name, whether it is integrated or dedicated, dedicated/shared video memory as applicable, driver version and driver date. Also record the active display's resolution and refresh rate. Distinguish dedicated VRAM from shared system memory; do not add them together or mistake a capped operating-system field for the true VRAM capacity.
   - Windows: run `dxdiag /t dxdiag_report.txt`, wait for the report to finish, then inspect its Display/Render sections for GPU name, display memory, driver version/date and display mode. Use Windows Settings → System → Display → Advanced display to confirm resolution and refresh rate. `Win32_VideoController.AdapterRAM` can be capped at 4 GB and should not be treated as authoritative for larger VRAM.
   - Linux: `lspci -k | grep -A3 -i vga` can identify graphics devices and kernel drivers. Use available built-in display settings to record resolution and refresh rate. If VRAM, driver date or another field is not exposed, write `not reported` rather than guessing.
2. **GPU activity evidence — `gpu_idle.png` and `gpu_video.png`:** On Windows, capture the GPU panel in Task Manager → Performance. The idle screenshot should show utilisation and GPU memory. For the second screenshot, play a 1080p video fullscreen for one minute and capture the same panel. Select the relevant engine graph (for example, Video Decode) where available. Record the video player and the approximate capture time in your report. Do not claim that every GPU engine must show high utilisation; hardware acceleration and video content affect the result.
   - Linux-only learners: complete this screenshot task on a TOPS lab Windows PC only with the trainer's permission. Do not install a monitoring tool on your own PC.
3. **CPU sustained-speed observation — `cpu_sustained_speed.txt`:** The goal is to observe how CPU clock behaviour changes during a sustained workload. A five-minute all-core stress test can cause high temperatures, fan noise, power draw or throttling. Do not run it on a personal, unfamiliar, poorly ventilated or already overheating computer. Prefer a trainer-supervised lab desktop with known-good cooling and temperature monitoring. Record CPU model, workload start/end, clock reading at 60-second intervals, and any observed throttling or warnings. If safe temperature monitoring is unavailable, do not perform the full-load test; record that limitation and use a normal workload observation instead.
   - Windows lab example supplied for trainer-supervised use: `1..$env:NUMBER_OF_PROCESSORS | ForEach-Object { Start-Job { while($true){} } }`. Record performance with `(Get-Counter '\Processor Information(_Total)\% Processor Performance').CounterSamples.CookedValue`. Stop the load after no more than five minutes and clean up jobs with `Get-Job | Stop-Job; Get-Job | Remove-Job -Force`.
   - Linux lab example supplied for trainer-supervised use: start one `yes > /dev/null &` process per logical CPU, observe with `grep MHz /proc/cpuinfo`, and stop the test with `pkill yes`. The reported MHz values are instantaneous observations and may vary between cores.
   - Keep vents unobstructed, save all work first, do not leave the load unattended, and stop immediately if the machine becomes unusually hot, unstable, noisy, or displays a thermal warning. Never exceed five minutes.
4. **Cooling map — `cooling_map.png`:** Create an annotated photo or diagram identifying every externally visible vent and fan you can safely identify, whether the system uses air or liquid cooling (or whether the cooler type is unknown), and arrows showing the expected intake-to-exhaust airflow. Do not assume every vent contains a fan. You may use a thin paper strip near an external vent while the PC is operating to observe airflow, keeping it clear of openings and moving parts. Never insert anything into a vent.
   - Keep your own PC closed. If internal fans, heatsinks, pump or radiator need to be identified, use a switched-off and unplugged TOPS lab desktop with the trainer present. Follow the trainer's ESD instructions; touch bare case metal only when instructed. Do not remove components or open a power supply.

### Submission and accuracy rules

- Include the fictional Surat textile studio name in `day4_gpu_report.txt`.
- Save all four Day 4 evidence files inside `pc_hardware_passport`.
- Use genuine observations. If a field cannot be confirmed, mark it `unknown` or `not reported`; do not invent model names, VRAM, temperatures, clock speeds or airflow direction.
- Do not install drivers, monitoring tools or other software.
- **Completion status:** Not completed until the reports and evidence are produced and reviewed.

---

## Day 5 — PC Assembly and Disassembly

**Study time:** 1 hour practical

### Practical session — 60 minutes

Use a desktop PC that you are authorised and trained to service. The goal is to practise a careful hardware workflow, document each step and verify the system afterwards. Continue in your `pc_hardware_passport` folder. Treat the machine as the workstation for a fictional college lab block that you name.

1. **Upgrade fit check — `upgrade_fit_check.csv`:** Assess whether the PC could accept each proposed item: one 16 GB DDR5 memory stick, one additional NVMe M.2 SSD, one 3.5-inch HDD and one PCIe graphics card. Use exactly these columns: `item,fits (yes or no),evidence_file`. Use only `yes` or `no` for the verdict; if the available evidence is insufficient, do not guess—write `no` and explain in a note that compatibility could not be verified. Base the checks on `day2_board_card.txt`, `slot_usage_map.txt` and `day3_ram_report.txt`, plus the exact motherboard manual and official compatibility information where needed.
   - **DDR5:** Confirm the board and CPU support DDR5, the current memory generation, available slot(s), capacity and supported module configuration. A free slot alone does not make DDR5 compatible.
   - **NVMe M.2:** Confirm an available M.2 socket supports PCIe/NVMe, the drive length is supported, and no lane/port-sharing restriction prevents its use.
   - **3.5-inch HDD:** Confirm a suitable physical drive bay, available SATA data port and SATA power connector. If case or PSU details are unknown, do not assume it fits.
   - **PCIe graphics card:** Confirm a compatible available PCIe slot, case clearance, PSU capacity and required power connectors. Slot presence alone is not enough.
   - Do not buy, order or install any proposed component. This is a compatibility assessment only.
2. **Baseline inventory — `before_inventory.txt`:** Capture a stable inventory before touching hardware. Put each command directly above its output. Include RAM module details, drive model/capacity, CPU name and GPU name. Do not include volatile `free` or `top` output.
   - Windows PowerShell examples:
     - `Get-CimInstance Win32_PhysicalMemory | Format-List DeviceLocator,Capacity,SMBIOSMemoryType,Speed,ConfiguredClockSpeed`
     - `Get-PhysicalDisk | Format-List FriendlyName,MediaType,BusType,Size`
     - `Get-CimInstance Win32_Processor | Format-List Name`
     - `Get-CimInstance Win32_VideoController | Format-List Name,DriverVersion`
   - Linux examples:
     - `sudo dmidecode -t memory`
     - `lsblk -o NAME,MODEL,SIZE,TYPE,TRAN`
     - `lscpu`
     - `lspci -nn | grep -Ei 'vga|3d|display'`
   - Record the date, device context and operating system. Redact serial numbers and other sensitive identifiers before including the output in a public repository.
3. **RAM reseat and comparison — `after_inventory.txt`, `inventory_diff.txt` and `ram_reseat.jpg`:** Reseat one removable RAM module only on a serviceable desktop and only if you have the manufacturer's instructions and appropriate supervision. A TOPS lab PC with the trainer present is preferred. If you are not trained, the device is sealed, the RAM is soldered, or warranty/safety conditions are unclear, do not open it; observe a trainer demonstration and document that the hands-on step was not performed.
   - Before opening: shut down fully, unplug the power cable and peripherals, follow the device manufacturer's guidance for disconnecting any internal battery (do not open or handle a battery unless trained), and use ESD precautions. Hold the power button for about 10 seconds only after external power is disconnected, if the manufacturer/trainer recommends it. Touch bare case metal only as part of the instructed ESD procedure; this is not a substitute for proper ESD protection.
   - Never open a PSU, never work on a powered system, and never open a sealed laptop. Do not force the RAM module or touch its contacts.
   - Photograph the correctly seated module beside a paper label for `ram_reseat.jpg`, without exposing serial numbers or personal information. Reassemble the case before reconnecting power.
   - Boot the PC and confirm that the expected RAM capacity is detected in BIOS/UEFI or the operating system. Record the actual boot result; do not claim success if the system fails to start or memory is missing.
   - Capture `after_inventory.txt` using the same commands and output format as the baseline. Create `inventory_diff.txt` with the comparison command and its output. Windows example: `Compare-Object (Get-Content before_inventory.txt) (Get-Content after_inventory.txt)`. Linux example: `diff -u before_inventory.txt after_inventory.txt`. An empty diff indicates identical text, but timestamps, ordering or harmless formatting differences can create a diff; explain any differences and compare the actual hardware fields. Never edit evidence merely to force an empty result.
4. **One-page PC passport — `pc_passport.pdf`:** Create a one-page summary for your fictional college lab block with six clearly labelled component panels: motherboard, CPU, RAM, storage, GPU and cooling. Values must match the evidence in your passport files. Include the date, the computer context and a brief source/evidence filename for each panel. Add a boot-check statement that reflects what actually happened after the reseat. Write “Boot check passed after reseat” only if you personally verified a successful boot and the expected memory was detected; otherwise state the real outcome or “not performed”. Use a word processor already installed, such as LibreOffice Writer, and export to PDF.

### Submission checklist

- `upgrade_fit_check.csv`
- `before_inventory.txt`
- `after_inventory.txt` (or a clear note explaining why the physical reseat was not performed)
- `inventory_diff.txt` (or a clear note explaining why comparison was not possible)
- `ram_reseat.jpg` (only if a supervised reseat was performed)
- `pc_passport.pdf`
- Keep all files inside `pc_hardware_passport`. Submit the folder for review.

**Accuracy and safety:** Do not purchase or install upgrade parts. Do not invent compatibility, hardware readings or a successful boot result. If the reseat is not safe or authorised, use a supervised demonstration instead. **Completion status:** Not completed until the evidence is produced and reviewed.

---

## Interview questions and model answers

### 1. What is the function of the motherboard in a computer system?

The motherboard is the main circuit board that connects the computer's components and allows them to communicate. The CPU, RAM, storage, GPU, power connectors, firmware and external ports connect directly or indirectly to it. Its chipset, sockets, slots and electrical pathways help coordinate communication and distribute power. A motherboard also determines important compatibility limits, such as supported CPU families, memory generation, expansion slots and storage interfaces.

### 2. Name two main differences between HDD and SSD storage devices.

1. **Technology:** An HDD stores data magnetically on spinning platters and uses moving read/write heads. An SSD stores data in flash memory and has no moving mechanical parts.
2. **Performance and durability:** SSDs generally provide much faster access and boot/load times, operate silently and tolerate movement better. HDDs are usually slower and more vulnerable to mechanical shock, but often offer a lower cost per gigabyte for large capacities.

### 3. Why is RAM important for a computer's performance?

RAM is the computer's fast, temporary working memory. The operating system and applications place data and instructions there while they are being used, allowing the CPU to access them much faster than it could from storage. Having enough RAM helps a computer run several applications smoothly. If RAM is insufficient, the system may rely more heavily on slower disk-based paging or swap, reducing responsiveness. RAM is volatile, so its contents are normally lost when power is removed.

### 4. What does a CPU do in a computer system?

The Central Processing Unit (CPU) executes program instructions and performs general-purpose calculations and logical operations. It fetches, decodes and executes instructions, coordinates many system operations, and works with memory and other devices. CPU performance depends on several factors, including architecture, core count, clock behaviour, cache and workload—not clock speed alone.

### 5. Where would you typically find the CPU, RAM, GPU and storage on a PC motherboard?

- **CPU:** Installed in the dedicated CPU socket, usually beneath a heatsink and fan or liquid-cooling block.
- **RAM:** Installed in long DIMM slots beside the CPU on a desktop motherboard.
- **GPU:** Usually a separate expansion card fitted into a PCIe x16-length slot. Some systems instead use graphics integrated into the CPU.
- **Storage:** An M.2 SSD fits into an M.2 socket on the motherboard. A 2.5-inch SATA SSD or 3.5-inch HDD is normally mounted in the case and connected to the motherboard using a SATA data cable; it also needs power from the PSU.

Exact positions vary by motherboard model. Always consult its manual.

### 6. Why is compatibility between a CPU and a motherboard important?

The CPU must physically and electrically match the motherboard. The socket must support the CPU, and the motherboard chipset, firmware/BIOS version, power delivery and manufacturer CPU-support list must also be suitable. A CPU can fit a socket but still be unsupported by a particular board or BIOS version. Check the exact motherboard model's CPU support list and BIOS requirements before purchasing or installing a processor.

### 7. What is the role of the chipset on a motherboard?

The chipset provides and manages important input/output connectivity and communication features for the platform. Depending on the platform, it helps provide or manage interfaces for USB, SATA, additional PCIe lanes and other devices. Modern CPUs also contain memory controllers and some PCIe controllers, so not every connection passes through the chipset. The chipset influences the board's feature set and expansion capabilities.

### 8. How would you identify a PCIe slot on a motherboard?

PCI Express (PCIe) slots are expansion connectors, commonly located below the CPU area. They come in different physical lengths, such as x1, x4, x8 and x16. A long x16-length slot is commonly used for a graphics card, while shorter slots often host network, sound or storage expansion cards. Physical length does not guarantee the number of electrical lanes; check the motherboard manual for the slot's actual configuration.

### 9. A motherboard has an LGA1200 socket. What does this tell you about CPU compatibility?

LGA1200 is a Land Grid Array socket with 1,200 contacts, used by selected Intel desktop processor generations, notably 10th-generation Core processors and supported 11th-generation models. It does **not** mean every Intel CPU will work. The exact motherboard chipset and model, BIOS version and CPU support list must be checked. LGA1200 CPUs are not compatible with physically different sockets such as LGA1700.

### 10. How would you safely remove and reinstall a RAM module?

1. Shut the computer down, switch off and unplug the PSU, and disconnect external power.
2. Press the case power button briefly after unplugging to help discharge residual power.
3. Work on a clean, dry surface and use appropriate ESD precautions, such as a properly grounded anti-static wrist strap.
4. Consult the motherboard manual to identify the correct DIMM slot and latch arrangement.
5. Release the retaining clips, holding the RAM module by its edges. Lift it straight out without touching the contacts.
6. Align the module's notch with the slot's key; DDR generations are not interchangeable.
7. Press evenly on both ends until it is fully seated and the retaining clips lock into place.
8. Reconnect power, start the computer and confirm that the correct memory capacity is detected in BIOS/UEFI or the operating system.

Never force a module. Some boards have one fixed latch, so follow the manual.

### 11. What is the main difference between DDR3, DDR4 and DDR5 RAM?

They are different generations of Double Data Rate synchronous memory. Each generation offers changes in data rates, power requirements, architecture and features. DDR4 generally operates at a lower nominal voltage than DDR3, and DDR5 lowers it further while introducing architectural changes such as on-module power management and improved memory-bank organisation. Their physical key notches and electrical specifications differ, so they are not interchangeable. The motherboard and CPU must support the specific generation.

### 12. How would you tell if a drive is an NVMe SSD by looking at it and its connection?

Many NVMe SSDs use the M.2 form factor and fit into a small M.2 socket on the motherboard, often secured with a small screw. However, **M.2 describes a form factor, not the storage protocol**: M.2 drives can use SATA or PCIe/NVMe. The connector's appearance alone is not always enough to identify the protocol. Check the drive's label/model number, manufacturer specifications and the motherboard manual. Some NVMe drives also use a PCIe expansion card rather than M.2.

### 13. When would you choose an SSD over an HDD for a new computer build?

Choose an SSD when fast booting, quick application launches, low latency, quiet operation, low power use and resistance to mechanical shock are priorities. An NVMe SSD is particularly useful for workloads that benefit from high storage throughput. An HDD can still be a cost-effective choice for large archives, backups or media libraries where capacity per cost matters more than speed. Many computers use an SSD for the operating system and applications alongside a larger HDD for bulk storage.

### 14. What is the primary function of a GPU in a computer?

A Graphics Processing Unit (GPU) performs graphics and image-processing work, including rendering the desktop, video and 3D scenes. Its highly parallel design also makes it useful for workloads such as scientific computing, machine learning and video processing. A GPU may be integrated into the CPU or installed as a dedicated expansion card. Display outputs are available only where the system's graphics hardware and board design provide them.

### 15. Explain the difference between air cooling and liquid cooling in PCs.

- **Air cooling:** A heatsink draws heat away from the CPU or another component. A fan moves air across the heatsink's fins and out of the case.
- **Liquid cooling:** A pump circulates coolant through a cold plate or water block attached to the component. The warmed coolant travels to a radiator, where fans remove the heat.

Both methods transfer heat away from components. The right choice depends on cooling demand, case compatibility, noise, cost, maintenance and installation complexity.

### 16. How would you identify a GPU inside a desktop PC case?

A dedicated GPU is usually a large circuit board installed horizontally or vertically in a PCIe slot, commonly an x16-length slot. It often has one or more fans and display connectors such as HDMI or DisplayPort on the rear expansion bracket. Some powerful GPUs require separate PCIe power cables from the PSU. Do not confuse a GPU with integrated graphics, which is part of the CPU and does not appear as a separate expansion card.

### 17. A user wants to upgrade their graphics for gaming. What should you check on the motherboard before installing a new GPU?

Check that there is a suitable, available PCIe x16-length slot and review the motherboard manual for its electrical lane configuration and any slot-sharing restrictions. Then check the GPU's physical dimensions and case clearance, PSU wattage and quality, required power connectors, cooling/airflow, and compatibility with the rest of the system. Also consider display connections and the monitor's requirements. A PCIe GPU is generally designed for backward compatibility across PCIe generations, but platform-specific limitations can affect performance.

### 18. Give one advantage and one disadvantage of liquid cooling compared with air cooling.

**Advantage:** A well-designed liquid-cooling system can move heat to a radiator positioned for effective heat dissipation and can provide strong cooling for high-heat CPUs.

**Disadvantage:** It is generally more complex and expensive than a basic air cooler. Pumps can fail, and although leaks are uncommon in properly installed sealed all-in-one units, liquid introduces a potential leak risk. Air coolers are often simpler to install and maintain.

### 19. Walk through assembling a desktop PC from scratch. What key steps would you document?

1. **Plan and verify:** Record component models and check CPU, motherboard, RAM, case, GPU, storage, cooler and PSU compatibility.
2. **Prepare safely:** Work on a clear surface, use ESD precautions and keep screws organised.
3. **Prepare the motherboard:** Outside the case where practical, install the CPU according to the socket markings, install RAM in the recommended slots, and fit an M.2 SSD if applicable.
4. **Install cooling hardware:** Fit the correct mounting brackets, thermal paste if required, and the CPU cooler. Connect the CPU_FAN or designated pump/fan headers as specified by the cooler and motherboard manuals.
5. **Prepare the case:** Fit the correct I/O shield if it is separate, check motherboard standoffs and install case fans as needed.
6. **Install the motherboard:** Align it with the I/O opening and standoffs; secure it without overtightening.
7. **Install the PSU:** Secure it in the case and route the required power cables.
8. **Connect power and storage:** Connect the 24-pin motherboard cable, CPU EPS power, SATA data and SATA power cables where required, and front-panel, USB and audio headers.
9. **Install the GPU:** Seat it in the appropriate PCIe slot, secure it to the case and connect its required PSU cables.
10. **Inspect and power on:** Check that no loose screws remain, fans are unobstructed, cables are clear of blades, and all connections are seated.
11. **First boot:** Enter BIOS/UEFI, confirm CPU, RAM and storage detection and check temperatures. Then install the operating system, drivers and updates, and run appropriate stability checks.

Document component model/serial details where appropriate, slot locations, cable connections, BIOS settings, photographs, test results and any issues. Do not publish serial numbers or other sensitive identifiers publicly.

### 20. During disassembly, why is it important to document and label each step?

Documentation helps ensure components and cables are reinstalled correctly and in the correct locations. It reduces mistakes, speeds up troubleshooting, preserves evidence of the original configuration and makes the work repeatable for another technician. Photos, labels and a screw/parts organiser are useful, especially when connectors or screws look similar.

### 21. If a PC does not power on after assembly, what are the first three things you would check?

1. **Power and connections:** Confirm the wall outlet, power cable, PSU switch and any required PSU connections. Reseat the 24-pin motherboard and CPU EPS power connectors. Check the case power-switch lead against the motherboard manual.
2. **RAM and essential components:** With power disconnected, reseat the RAM and test the recommended single-DIMM slot from the manual. Check that the CPU and cooler are installed correctly.
3. **Short circuits and installation:** Check motherboard standoffs are only under mounting holes, and look for loose screws or trapped cables that could cause a short. Check diagnostic LEDs or beep codes if available.

Disconnect power before touching internal components. If the system powers on but shows no display, troubleshoot that separately by checking monitor input, display cable and GPU seating/power.

### 22. How would you safely handle and install a CPU to avoid damaging it?

Shut down and disconnect power, use ESD precautions, and consult the motherboard and CPU installation manuals. Hold the CPU only by its edges and avoid touching contact pads or pins. Inspect the socket and processor for damage. Align the triangle/marker on the CPU with the matching socket marker and lower it gently into place—never force it. Secure the retention mechanism as instructed, apply thermal paste if the cooler does not already have it, and install the cooler evenly. On LGA sockets the delicate pins are in the motherboard socket; on PGA-style designs pins may be on the CPU, so take care with the specific design.

### 23. Given a motherboard, CPU, RAM, GPU, SSD and HDD, how do you determine the correct installation order?

First verify compatibility using the motherboard manual and component specifications. A practical order is:

1. Install the CPU into the correct socket.
2. Install the RAM in the recommended DIMM slots.
3. Install an M.2 SSD while the motherboard is accessible, if that is the chosen drive type.
4. Install the CPU cooler and connect its fan/pump header.
5. Mount the motherboard in the case using the correct standoffs.
6. Install the PSU and connect motherboard and CPU power.
7. Mount the HDD (and any 2.5-inch SATA SSD) in a drive bay; connect SATA data to the motherboard and SATA power from the PSU.
8. Install the GPU in the recommended PCIe slot and connect its required power cables.
9. Connect front-panel and remaining case cables, inspect everything, then power on and verify detection.

The exact order can vary with case design and cooler access. Follow the manuals and avoid obstructing components that will be difficult to reach later.

### 24. What could happen if you forget to connect the CPU fan during assembly?

The CPU may overheat quickly because heat is not being removed effectively. The system may warn, throttle performance, shut down automatically or refuse to boot, depending on the motherboard and firmware. Repeated operation while overheating can cause instability and may damage hardware. Always connect the cooler's fan to the correct header (often CPU_FAN) and verify that the cooling system operates before running demanding workloads.

### 25. How would you use an AI assistant like ChatGPT to troubleshoot a PC that will not boot, and how would you verify its advice?

I would give the assistant the exact symptoms, component models, recent changes, diagnostic LED/beep patterns and steps already tried—without sharing passwords, licence keys or personal data. I would ask for a safe, ordered troubleshooting checklist, starting with simple checks such as power, cable seating, RAM seating and display connections. I would change one thing at a time and record the result. Before following hardware-specific advice, I would verify it against the motherboard, CPU, GPU and PSU manufacturers' official manuals and support pages. I would not follow instructions that involve unsafe electrical work, bypassing protections or unsupported firmware changes. AI can make mistakes, so it is a helper rather than the final authority.

### 26. How could AI image recognition help identify unknown hardware components, and what are its limitations?

A user could take a clear, well-lit photograph of the component and ask an image-recognition tool to suggest whether it is a RAM module, GPU, storage drive, connector or motherboard header. The user should include visible model numbers and compare the suggestion with manufacturer documentation. Limitations include poor lighting, obstructed labels, similar-looking components, uncommon hardware, misleading camera angles and AI misidentification. An image alone may not reveal electrical specifications or whether a component is compatible. Confirm the model and pinout using official documentation before connecting or buying anything.

### 27. If you upgrade to DDR5 RAM and a new GPU, what motherboard features must you check?

For DDR5, confirm that the motherboard and CPU memory controller support DDR5, that the board has compatible DDR5 DIMM slots, and that the chosen capacity, module configuration and speed are supported. Check the motherboard's memory support list where available. DDR5 modules cannot be installed in DDR4 slots. For the GPU, check for an available compatible PCIe x16-length slot, case clearance and any lane-sharing limitations. Also verify PSU capacity and connectors, GPU dimensions, cooling and monitor connections. Confirm the motherboard BIOS supports the selected CPU and the overall configuration.

### 28. How does HDD versus NVMe SSD storage affect assembly and component placement?

An NVMe M.2 SSD is normally installed directly into an M.2 socket on the motherboard and secured with a small screw or latch; some boards provide an M.2 heatsink. It does not need a separate SATA data cable or SATA power cable. An HDD is mounted in a compatible drive bay and needs both a SATA data connection to the motherboard and SATA power from the PSU. The choice affects cable routing, available drive bays, airflow and access to M.2 sockets. Check the motherboard manual because using certain M.2 sockets can disable or share bandwidth with specific SATA ports or PCIe slots.

### 29. During PC assembly, how do cooling choices affect installation and positioning of the CPU, GPU and RAM?

The CPU cooler must match the CPU socket and case clearance. Large air coolers can overhang RAM slots or restrict access to memory modules, so check cooler height, RAM clearance and installation order before fitting them. Liquid-cooling radiators need a compatible case mounting position, enough space for the radiator and fans, and careful tube routing that does not obstruct RAM or the GPU. The GPU needs sufficient length, width, slot space and airflow; a large GPU can block other expansion slots or affect radiator placement. Plan fan direction and case airflow to bring cool air in and exhaust warm air. Follow the case, motherboard, GPU and cooler manuals, and ensure all fans and pumps are connected to the correct headers.

---

## Practical knowledge checks

After studying this module, practise the following with a powered-off desktop or a labelled hardware diagram:

- Identify the motherboard, CPU socket, DIMM slots, PCIe slots, M.2 sockets and SATA ports.
- Distinguish an HDD, a 2.5-inch SATA SSD and an M.2 SSD; use the model specification to confirm SATA versus NVMe.
- Read a motherboard manual to check CPU, RAM and storage compatibility.
- Practise explaining safe ESD handling and RAM installation steps.
- Create a component compatibility checklist before planning a PC build.

## Important accuracy and safety notes

- Always use the exact motherboard manual and CPU support list; socket fit alone does not prove compatibility.
- M.2 is a form factor. It does not by itself prove that a drive uses NVMe.
- Disconnect mains power before installing or removing internal components, and use ESD precautions.
- Never force CPUs, RAM or expansion cards into sockets or slots.
- This page documents study material and model answers. It does not indicate that the learner has completed the module, performed a practical build, passed a CompTIA exam or earned a certification.


## Day 1 practical assignment — Hardware Components Passport

The practical assignment for this module is documented separately so the study guide remains easy to navigate.

**Assignment:** [Day 1 — Hardware Components Passport](Assignments/Day-01-Hardware-Components-Assignment.md)

It requires an actual hardware specification report, an original file-save journey diagram, idle/workload evidence and a six-row component inventory. The assignment status remains **not started** until the learner completes and reviews the evidence.
