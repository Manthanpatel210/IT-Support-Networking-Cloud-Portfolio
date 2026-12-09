# Day 1 Assignment — Hardware Components Passport

**CompTIA A+ section:** Hardware and Components Basics  
**Assignment status:** In progress — Task 1 hardware details collected; remaining evidence is pending  
**Purpose:** Identify the actual hardware in your own computer, explain how its components work together, and collect evidence from your own system.

> Complete this assignment using your own PC or laptop. Do not invent specifications or copy another person's results. Record the exact model names reported by your operating system or printed on the manufacturer's label. This assignment is a learning task; adding it to the portfolio does not mean it has been completed.

## Learning objectives

By the end of this assignment, you should be able to:

- Identify the motherboard, CPU, RAM, GPU, storage and power source.
- Use built-in operating-system commands to inspect hardware.
- Explain how a file moves through the CPU, RAM, storage and display during normal use.
- Compare basic system readings when the computer is idle and under a defined workload.
- Record hardware specifications in a structured inventory.

## Submission folder

Create this folder on your own PC or laptop:

```text
pc_hardware_passport/
├── day1_specs.txt
├── file_save_journey.png
├── idle_reading.png       # Windows
├── load_reading.png       # Windows
├── idle_reading.txt       # Linux
├── load_reading.txt       # Linux
└── component_inventory.csv
```

Use the files that apply to your operating system. Do not create fake evidence for files that do not apply.

---

## Task 1 — Collect your actual PC hardware specifications

Create `pc_hardware_passport/day1_specs.txt`.

For every command, paste the command first and its actual output immediately below it. Include:

- CPU model and physical core count.
- Total installed RAM.
- Every detected storage drive, including model and capacity.
- GPU name.
- Motherboard manufacturer and model.

### Windows — PowerShell

Open PowerShell. Run each command and copy both the command and its output into `day1_specs.txt`.

**CPU model and core count**
```powershell
Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors
```

**Total installed RAM**
```powershell
Get-CimInstance Win32_ComputerSystem | Select-Object @{Name="TotalRAM_GB";Expression={[math]::Round($_.TotalPhysicalMemory / 1GB, 2)}}
```

**Storage drive models and sizes**
```powershell
Get-PhysicalDisk | Select-Object FriendlyName, MediaType, @{Name="Size_GB";Expression={[math]::Round($_.Size / 1GB, 2)}}
```

**GPU name**
```powershell
Get-CimInstance Win32_VideoController | Select-Object Name
```

**Motherboard manufacturer and model**
```powershell
Get-CimInstance Win32_BaseBoard | Select-Object Manufacturer, Product
```

If a command returns incomplete information, note that limitation. Do not guess or replace missing values with specifications from a different computer.

### Linux — Terminal

Run the commands below and save each command with its output in `day1_specs.txt`.

**CPU model, cores and architecture**
```bash
lscpu
```

**Total RAM**
```bash
free -h
```

**Storage drive models and sizes**
```bash
lsblk -o NAME,MODEL,SIZE,TYPE
```

**GPU name**
```bash
lspci | grep -Ei 'VGA|3D|Display'
```

**Motherboard manufacturer and model**
```bash
sudo dmidecode -t baseboard
```

Use only commands and utilities already available on your system. Do not install anything. If `lspci` or `dmidecode` is unavailable, record that clearly rather than installing it; where readable, you can inspect existing DMI information under `/sys/devices/virtual/dmi/id/` (for example, `board_vendor` and `board_name`). Some systems restrict hardware details, especially virtual machines.

**Task 1 evidence:** `day1_specs.txt`

---

## Task 2 — Create a file-save journey diagram

Create an original diagram named `file_save_journey.png` for a fictional Ahmedabad CA firm. Choose a professional fictional firm name, for example **Sabarmati Ledger & Tax Associates**.

Show one user action:

**Opening a 20 MB Excel workbook, editing it and saving it.**

Your diagram must show and explain the role of:

1. **Display:** The user sees the spreadsheet and its contents.
2. **CPU:** Executes application instructions and processes calculations and user actions.
3. **RAM:** Holds active application code and working data while the workbook is open.
4. **Storage drive:** Reads the workbook when opened and writes the saved file when the user saves it.
5. **Motherboard:** Provides the physical connections and communication pathways between the CPU, RAM, storage and other devices.

### Diagram requirements

- Put the real model names from your `day1_specs.txt` on the relevant hardware boxes.
- Label every arrow with what is being transferred or communicated.
- Show the opening/read path and the saving/write path; do not imply that the entire 20 MB file must travel directly through every component in one simple sequence.
- Include the fictional firm's name and the scenario.
- Use a free diagramming tool such as diagrams.net or LibreOffice Draw.
- Create your own diagram. Do not reuse a stock PC image or an existing diagram.
- Export the finished diagram as PNG.

**Task 2 evidence:** `file_save_journey.png`

---

## Task 3 — Compare idle and workload readings

Capture two readings from your own computer.

### Windows

Use **Task Manager → Performance**. Capture the CPU, Memory, Disk and GPU panels for both readings.

**Idle reading**
1. Close unnecessary applications and browser windows.
2. Wait a few minutes for background activity to settle.
3. Open Task Manager → Performance.
4. Capture the CPU, Memory, Disk and GPU panels.
5. Save the screenshot as `idle_reading.png`.

**Workload reading**
1. Open 15 browser tabs.
2. Play one 1080p video.
3. Allow the system a short time to respond to this workload.
4. Capture the same CPU, Memory, Disk and GPU panels.
5. Save the screenshot as `load_reading.png`.

Do not install a benchmark or stress-testing application. The workload is the browser tabs and video specified above. If your system does not have a dedicated GPU or a GPU panel is unavailable, record that limitation honestly.

### Linux

Save the output of the following commands for both conditions.

**Idle**
```bash
top -bn1 | head -15
free -h
```
Save as `idle_reading.txt`.

**Workload**
1. Open 15 browser tabs and play one 1080p video.
2. Run the same commands:
```bash
top -bn1 | head -15
free -h
```
Save as `load_reading.txt`.

Do not install a stress or benchmark tool. Keep the command and its output in each text file.

### Short comparison

At the end of your evidence, add a short note comparing idle and workload readings. Describe what changed in CPU activity and memory use, and any visible disk or GPU activity. Do not invent percentages or claim a measurement that is not visible in your evidence.

**Task 3 evidence:** Windows: `idle_reading.png` and `load_reading.png`; Linux: `idle_reading.txt` and `load_reading.txt`.

---

## Task 4 — Complete your six-component inventory

Create `pc_hardware_passport/component_inventory.csv`.

The CSV must contain the header below and **exactly six data rows**—one each for motherboard, CPU, RAM, storage, GPU and power source.

```csv
component,make_model,key_spec,user_replaceable
motherboard,,,
CPU,,,
RAM,,,
storage,,,
GPU,,,
power source,,,
```

Fill every cell:

- `component`: use the six component names shown above.
- `make_model`: use the actual manufacturer and model. If a component is integrated or the exact model is not exposed, state that accurately (for example, `Integrated graphics — exact model reported in Task 1`).
- `key_spec`: include a useful specification such as core count, capacity, interface, memory type, drive capacity, or rated power.
- `user_replaceable`: enter only `yes` or `no`.

For the **power source**, read the rating and model from the laptop power adapter label or desktop PSU label. Do not open a power supply. If the label is inaccessible, record that the specification could not be verified.

For replaceability, check the computer manufacturer's support/service documentation. Laptop CPUs and RAM may be soldered; do not assume that a component is replaceable just because it is listed by the operating system. A desktop component may be physically replaceable but still require compatibility checks.

**CSV validation:** Confirm that the file has one header row, exactly six data rows, four columns per row and no empty cells.

**Task 4 evidence:** `component_inventory.csv`

---

## Progress update — 2026-12-09

The user supplied a Windows 11 hardware report, memory-module information and computer model. The collected values are recorded in [`pc_hardware_passport/day1_specs.txt`](pc_hardware_passport/day1_specs.txt). Confirmed values: AMD Ryzen 5 7535HS (6 cores / 12 logical processors), one Samsung M425R1GB4BB0-CQKOL memory module (8 GB; speed field reports 4800), 7.21 GB total physical memory reported by `Win32_ComputerSystem`, WD PC SN810 SDCPNRY-512G-1006 SSD (476.94 GB reported), AMD Radeon(TM) Graphics, NVIDIA GeForce RTX 2050, HP motherboard product identifier 8C30, and laptop family `Victus by HP Gaming Laptop 15-fb1xxx`. The user subsequently supplied HP product number `8L083PA#ACJ`. HP's support portal identifies base product `8L083PA` as `Victus Gaming Laptop 15-fb1001AX`. RAM type, power adapter details, component replaceability, diagram and idle/load evidence are not yet fully verified or complete. Kingston's third-party compatibility configurator lists the matching `8L083PA` system part number and indicates removable DDR5 memory with two sockets; this is useful compatibility evidence but is not a substitute for HP service documentation.

## Final submission checklist

- [ ] Created the `pc_hardware_passport` folder.
- [ ] `day1_specs.txt` contains each command followed by its real output.
- [ ] `file_save_journey.png` is original, labelled and uses actual hardware model names.
- [ ] Idle and workload evidence is saved for the operating system used.
- [ ] `component_inventory.csv` has exactly six complete data rows.
- [ ] No hardware specifications or test results have been invented.
- [ ] No serial numbers, passwords, personal files or other sensitive information are included in public evidence.

## Safety and privacy

- Do not open a PSU or laptop power adapter.
- Do not remove internal components for this assignment.
- Do not run commands that modify disks, firmware or system configuration.
- Do not publish serial numbers, device IDs, usernames, private network details or personal information in screenshots.
- If a command requires a tool that is not already installed, do not install it; record the limitation.

## Completion record

**Status:** In progress — Task 1 collected; Tasks 2–4 and additional verification pending  
**Date completed:** _Add only after completing the work._  
**Validation notes:** Windows 11 hardware details and HP product number `8L083PA#ACJ` supplied by the user and recorded. HP identifies the product as `Victus Gaming Laptop 15-fb1001AX`. Installed RAM module details are recorded; adapter rating, official service/replaceability confirmation and performance evidence remain unverified.  
**Evidence review:** _Mark complete only after checking all four tasks._

This assignment is complete only when the required evidence has been created and reviewed. The assignment being listed in this repository is not evidence that it has already been performed.
