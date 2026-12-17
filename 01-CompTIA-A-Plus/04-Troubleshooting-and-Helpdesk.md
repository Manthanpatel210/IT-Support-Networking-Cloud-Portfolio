# A+ — Troubleshooting and Helpdesk

**Study guide:** 25 interview questions with model answers  
**Learning status:** Study material added; learning in progress

This guide covers safe hardware diagnosis, power and boot troubleshooting, POST/BIOS behaviour, storage and memory faults, helpdesk communication, documentation, and responsible use of AI-assisted troubleshooting.

## Visual study aid

![Safe IT troubleshooting workflow](images/troubleshooting-flow.svg)

---

## 1. What is the purpose of a multimeter when troubleshooting a computer hardware issue?

A digital multimeter measures electrical values such as **DC/AC voltage, resistance, and continuity** (and current when configured correctly). In PC support, it can help check whether a power supply rail or adapter provides the expected voltage, whether a cable or fuse has continuity, and whether a circuit is open or shorted.

Use the correct meter mode, range, probes, and safety procedure. Never measure resistance or continuity on an energized circuit. Avoid probing live motherboard circuits unless trained and equipped to do so.

## 2. Name two software diagnostic tools commonly used to check hardware health.

1. **Windows Memory Diagnostic** — performs memory tests and can help identify RAM errors.
2. **CrystalDiskInfo** — reads supported drive S.M.A.R.T. health information, temperatures, and warning indicators for HDDs and SSDs.

Other useful tools include the manufacturer's SSD diagnostic utility, MemTest86, Windows Event Viewer, and built-in UEFI diagnostics. A clean test does not guarantee that a component is fault-free.

## 3. What is a POST card, and how does it assist during hardware troubleshooting?

A **POST (Power-On Self-Test) diagnostic card** is an add-on card that reads diagnostic codes produced by a compatible motherboard/firmware during startup. The displayed code can indicate the stage at which initialization stopped, helping narrow down possible faults such as memory, CPU, graphics, or other device initialization.

The code must be interpreted using the motherboard or card manufacturer's documentation. Compatibility varies: modern systems may use different diagnostic interfaces, onboard LEDs, numeric displays, or firmware logs instead.

## 4. Describe a scenario where you would choose a software diagnostic tool over a physical tool like a multimeter.

If a PC boots normally but the user reports slow file access and occasional drive warnings, I would first use a drive-health utility and the operating system's event logs to inspect S.M.A.R.T. attributes and storage errors. These tools provide information that a multimeter cannot, such as drive-reported health indicators and logged I/O failures.

A multimeter is more appropriate for electrical checks, such as verifying an adapter's output voltage. Choose the tool that tests the suspected failure, and confirm findings with another reliable method where possible.

## 5. List three common symptoms of a failing hard drive.

- Repeated clicking, grinding, or unusual mechanical noises from an HDD. (SSDs have no moving parts and generally do not click.)
- Files becoming corrupted, disappearing, or taking unusually long to open or copy.
- Frequent read/write errors, freezes during disk access, or S.M.A.R.T. warnings.

A failing drive may also disappear intermittently or cause boot failures. **Back up important data immediately** if the drive is still accessible; avoid unnecessary stress tests or repeated power cycles on a mechanically failing drive.

## 6. If a computer is not powering on at all, what is the first component you would check with a multimeter, and why?

I would begin with the **external power source and power supply unit (PSU)**, because the system cannot start if it is not receiving appropriate input power or the PSU is not providing its required outputs. First verify the wall outlet, power cable, and PSU switch. If trained, use a suitable PSU tester or multimeter to check specified output rails.

Do not open the PSU enclosure: capacitors can retain dangerous charge even after it is unplugged. A known-good, correctly rated PSU can also be used as a controlled substitution test.

## 7. How would you use a multimeter to test whether a power supply unit (PSU) is functioning correctly?

Use a PSU tester where available; it is generally safer and simpler. If using a multimeter, only do so if trained to work around energized equipment:

1. Consult the PSU manufacturer's pinout and ATX specification for the connector and expected rail tolerances.
2. Disconnect the PSU from the computer as appropriate and follow a recognized test procedure; never guess connector pins or short pins with improvised tools.
3. Set the meter to the correct **DC voltage** range and use insulated probes.
4. Measure the specified rails at the appropriate connector/test point and compare readings with the PSU specification.
5. If readings are outside tolerance, unstable, or absent, stop and test with a known-good PSU or qualified technician.

A no-load reading alone does not prove that a PSU is healthy under load. Never open the PSU or touch exposed internal components.

## 8. A PC is randomly restarting. What hardware components would you test, and what symptoms would you look for in each?

- **PSU:** unstable or insufficient power, sudden shutdowns, or restarts under load. Test with a PSU tester or known-good, adequately rated unit.
- **RAM:** memory errors, crashes, or blue screens. Run a memory diagnostic and test modules individually.
- **CPU and cooling:** overheating, thermal throttling, or shutdowns. Check temperatures, fan operation, heatsink mounting, and dust.
- **GPU:** crashes during graphics workloads, artifacts, or driver resets. Check power connectors, temperatures, seating, and test with integrated graphics or a known-good GPU if available.
- **Storage:** I/O errors, freezes, or boot problems. Review drive health and system logs.
- **Motherboard:** damaged components, loose connectors, or intermittent faults. Inspect carefully for visible damage and verify connections.

Check system logs and change one variable at a time. Random restarts can also be caused by software, drivers, or power from the building, so do not assume a hardware fault without evidence.

## 9. What is the role of the BIOS during the boot process?

The BIOS (or, on most modern PCs, **UEFI firmware**) initializes and checks essential hardware, performs early startup diagnostics, identifies bootable devices, and selects a boot target according to the configured boot order. It then starts the bootloader, which loads the operating system.

Firmware setup also stores configuration such as date/time, boot order, and supported hardware settings. BIOS is the older firmware model; UEFI is its modern successor.

## 10. Explain what POST is and what happens if a POST error is detected.

**POST (Power-On Self-Test)** is the firmware's initial set of checks after the computer is switched on. It checks and initializes essential components such as the CPU, memory, and graphics/display path, along with other platform devices.

If a problem is detected, the system may show an on-screen message, emit beep codes, display a diagnostic LED or code, or stop before booting the operating system. The exact indication depends on the motherboard and firmware. Record the message or code and consult the system manufacturer's documentation.

## 11. You see a series of beeps when starting a computer. How would you use POST error codes to identify the faulty component?

1. Record the exact pattern: number of beeps, length, pauses, and whether the pattern repeats.
2. Identify the motherboard or system manufacturer and exact model.
3. Look up the beep pattern in that manufacturer's service manual or firmware documentation.
4. Follow the documented diagnostic steps for the indicated subsystem.
5. Reseat or test the suspected component only after powering off, unplugging the PC, and following ESD precautions.

Beep patterns are **not universal**. The same pattern can mean different things across BIOS vendors and models, and some systems have no speaker or use LEDs instead. Treat the code as a clue, not proof that a particular part is defective.

## 12. Given a POST error code indicating a memory failure, what steps would you take to troubleshoot the issue?

1. Power off, unplug the computer, and use ESD precautions.
2. Check the motherboard manual for the correct memory type, supported capacity, slot population order, and diagnostic meaning.
3. Reseat the RAM modules and check that the latches engage.
4. Try one module at a time in the recommended slot; test each module and slot systematically.
5. If supported, clear CMOS using the manufacturer's procedure and return memory settings to defaults.
6. Check compatibility, memory speed, and whether the system needs a firmware update (only after confirming the update is appropriate and safe).
7. Run a memory test once the system can boot.

If the error remains with known-good compatible RAM, investigate the motherboard, CPU memory controller, socket/pins, and power connections.

## 13. How can you differentiate between a BIOS error and an operating system error during startup?

A **firmware/POST problem** usually appears before the operating system starts: diagnostic LEDs or beeps, a firmware error message, failure to detect RAM or storage, or inability to reach the boot-device selection screen.

An **operating-system problem** usually occurs after firmware has completed POST and handed control to the bootloader: for example, a Windows recovery screen, kernel panic, boot loop, or OS-specific error message.

Check whether the firmware setup screen is accessible and whether the boot drive is detected. The point at which startup fails helps narrow the layer, although a hardware fault can also cause an operating-system crash.

## 14. A computer displays no video output but powers on with fans spinning. List practical steps to diagnose the issue, focusing on GPU and RAM.

1. Check the monitor's power, selected input, cable, and connection; test another cable or display if possible.
2. Confirm the cable is connected to the correct output. If using a discrete GPU, connect to the GPU rather than the motherboard unless integrated graphics are available and enabled.
3. Power down and unplug the PC. Reseat the GPU and its required PCIe power connectors.
4. Reseat RAM. Test one module at a time in the motherboard-recommended slot.
5. Observe motherboard debug LEDs, POST display, or beep codes and consult the exact model's manual.
6. If the CPU supports integrated graphics, remove or bypass the discrete GPU and test the motherboard video output as documented.
7. Test with known-good compatible RAM or GPU if available.

Do not remove or reseat components while the system is powered. Fans spinning only confirms that some power is present; it does not prove that POST completed.

## 15. If a system is not detecting a newly installed SSD, what troubleshooting steps would you perform?

- Confirm the SSD type and interface (SATA or M.2 NVMe/SATA) are supported by the motherboard and the specific slot.
- Reseat the drive and check its mounting and connections.
- For a SATA SSD, check both the SATA data cable and power connector; try another cable or port.
- Check UEFI/BIOS storage information and the motherboard manual for M.2/SATA port-sharing rules that may disable certain ports.
- In the operating system, inspect Disk Management (Windows) or an equivalent disk utility. A new drive may need initialization and a partition/filesystem before it appears in File Explorer.
- Check Device Manager or system logs and use the SSD manufacturer's diagnostic tool where appropriate.
- Test the SSD in a known-compatible system or enclosure.

Do not initialize, format, or repartition a drive that may contain needed data. Confirm the correct disk before making destructive changes.

## 16. Create a basic checklist for diagnosing hardware issues in a desktop PC.

- [ ] Ask the user what happened, when it started, and what changed recently.
- [ ] Record symptoms, error messages, beep patterns, and recent hardware/software changes.
- [ ] Back up or protect important data when possible; obtain user approval before risky work.
- [ ] Check external power, outlet, cables, monitor, and peripherals.
- [ ] Shut down, unplug, and apply ESD precautions before opening the case.
- [ ] Inspect for loose connections, dust blockage, damaged cables, and visible component damage.
- [ ] Verify CPU, RAM, GPU, storage, and power connections are seated correctly.
- [ ] Check firmware diagnostics, POST indicators, and system logs.
- [ ] Run targeted memory and storage diagnostics.
- [ ] Test with known-good compatible components when appropriate.
- [ ] Change one item at a time and record each test and result.
- [ ] Confirm normal operation, run an appropriate stability check, and explain the outcome to the user.
- [ ] Document parts replaced, settings changed, data risks, and any follow-up actions.

## 17. What are some signs that RAM is failing, and how would you confirm your suspicion?

Possible signs include frequent blue screens, random restarts, application crashes, installation errors, corrupted data, failure to POST, or memory-related diagnostic codes. These symptoms are not unique to RAM.

To confirm, run Windows Memory Diagnostic or MemTest86, then test one module at a time in the recommended slot. Repeat with known-good compatible RAM if available. If errors follow a particular module across slots, that module is suspect; if errors remain with different modules in one slot, investigate the motherboard, CPU memory controller, or socket.

## 18. A user reports frequent blue screen errors. How would you determine if the problem is caused by faulty hardware or software?

1. Record the stop code, timing, recent changes, and any minidump information.
2. Check Windows Event Viewer and Reliability Monitor for related errors.
3. Determine whether the issue began after a driver, application, firmware, or operating-system update.
4. Update, roll back, or remove a suspected driver using a controlled approach; test in Safe Mode or a clean boot when appropriate.
5. Run memory diagnostics and check storage health, temperatures, and system power.
6. Check hardware connections and test suspected components individually.
7. Compare results after each change and review crash dumps with suitable diagnostic tools.

A repeatable crash after a specific driver change suggests a software cause; memory errors, drive faults, overheating, or failures across clean software environments suggest hardware. Neither pattern alone is conclusive.

## 19. You are given a PC with both a faulty GPU and a failing hard drive. Describe how you would systematically identify and resolve each issue.

First, document symptoms and protect the user's data. If the drive may be failing, prioritize a backup or controlled data recovery before lengthy diagnostics; avoid repeated scans that could worsen a failing drive.

Next, diagnose the display issue: verify monitor and cable, check GPU seating and power, inspect POST indicators, and test integrated graphics or a known-good compatible GPU. Confirm the system can display reliably.

Then address storage: check drive health and error logs, confirm the fault with appropriate diagnostics, and replace the drive if necessary. Install or restore the operating system and recover backed-up data only after the replacement is ready. Finally, test both graphics and storage operation, record parts and results, and obtain user sign-off.

## 20. During a case study, you encounter a system that fails to boot, emits three short beeps, and has no display. Walk through your troubleshooting process.

I would not assume that three short beeps always mean a RAM fault: beep-code meanings vary by BIOS vendor and motherboard.

1. Record the exact beep sequence and identify the PC/motherboard model and firmware vendor.
2. Look up the three-short-beep code in the manufacturer's service manual.
3. Check the monitor, cable, and display input, then power down and unplug the PC.
4. Apply ESD precautions; inspect and reseat RAM and GPU, and verify GPU power connectors.
5. Test one RAM module at a time in the recommended slot. If the documented code points to another subsystem, follow that guidance.
6. Use integrated graphics if supported, or a known-good compatible GPU, to isolate the display path.
7. If the issue persists, inspect motherboard diagnostic LEDs, CPU/socket, power connections, and test with known-good components.
8. Record every result and escalate if board-level diagnosis is required.

I would only replace a part after tests support that diagnosis.

## 21. How would you document your troubleshooting steps and findings when working on a multi-issue case?

Create a clear ticket or service report containing:

- User/device details required by the organization's process, asset ID, date, and technician.
- The user's description, impact, symptoms, and when each issue began.
- Recent changes and initial observations, including exact error messages and codes.
- Each diagnostic step in chronological order, the tool used, and the result.
- Evidence such as relevant log entries, diagnostic outputs, and approved photos (excluding passwords or sensitive data).
- Root cause or best-supported conclusion for each issue, clearly separating confirmed faults from possibilities.
- Repairs, parts, configuration changes, approvals, data backup/recovery actions, and costs if applicable.
- Final verification tests, user communication, unresolved risks, and recommended follow-up.

Use factual, concise language so another technician can continue the case without repeating work.

## 22. Explain how you would communicate your troubleshooting process and results to a non-technical user.

Use plain language and focus on the user's impact. Explain what the problem means, what you checked, what you found, what action you recommend, how long it may take, and whether there is any risk to their files or work. Avoid unexplained acronyms and blame.

For example: “The computer's memory test found errors, which can cause unexpected restarts. I am testing each memory module separately to identify the faulty part. I will confirm the replacement and check that the computer is stable before returning it.”

Ask permission before actions that may affect data, cost money, or interrupt service. Confirm that the user understands the result and knows what to do if the issue returns.

## 23. In a scenario where replacing a suspected faulty RAM module does not resolve the issue, what would your next steps be?

I would not assume the replacement module is faulty. I would:

1. Verify that the replacement RAM is compatible and supported by the motherboard and CPU.
2. Reseat it and confirm it is installed in the recommended slot.
3. Test one known-good module at a time across the recommended slots.
4. Check for a damaged DIMM slot, motherboard issue, or bent/damaged CPU socket pins where applicable.
5. Check CPU memory-controller compatibility, BIOS version, and memory settings; return to safe defaults if appropriate.
6. Verify PSU stability and motherboard power connections.
7. Use the board's diagnostic LEDs or POST code and follow its manual.

This process distinguishes a bad module from a slot, board, CPU memory-controller, firmware, or power issue.

## 24. How could you use an AI assistant like ChatGPT to help identify possible causes for a POST error code, and what would you do to verify the information provided?

I can give an AI assistant the exact motherboard or PC model, BIOS/UEFI vendor, diagnostic code or beep pattern, and observed symptoms. It can help generate a shortlist of possible causes, explain technical terms, and suggest a safe, ordered diagnostic checklist.

However, AI can be inaccurate or may confuse code meanings across manufacturers. I would verify every code against the exact motherboard/system service manual and manufacturer's support documentation. I would also check the board's diagnostic LEDs and confirm suggestions with controlled tests. I would never replace a component or change firmware settings solely because an AI suggested it.

Do not share passwords, recovery keys, serial numbers, or other sensitive information with an AI tool.

## 25. If you are unsure about the correct BIOS settings for a particular motherboard, how might AI tools help you, and why should you be cautious about using their recommendations?

AI tools can explain settings such as boot order, Secure Boot, virtualization, SATA mode, memory profiles, and fan control. They can help interpret a manual, explain the likely effect of a setting, and prepare questions or a checklist before making changes.

Be cautious because settings and menu names differ by motherboard model and firmware version. An incorrect change can prevent booting, reduce security, cause instability, or make an operating system unable to access its drive (for example, changing storage-controller mode). Verify advice against the exact motherboard manual and vendor guidance, record the original settings, change only what is necessary, and know how to restore defaults. Never flash firmware or change security/storage settings based only on a generic AI answer.

---

## Practical learning and safety notes

- **Safety first:** unplug equipment before reseating components; use ESD precautions; never open a PSU.
- **Protect data:** back up important files before drive repair, OS reinstallation, formatting, or other potentially destructive work.
- **Be systematic:** reproduce the symptom, isolate one variable at a time, and use known-good parts only when compatible.
- **Use manufacturer references:** POST beep codes, diagnostic LEDs, firmware menus, and component compatibility are model-specific.
- **AI is an assistant, not an authority:** verify technical recommendations against official documentation and real diagnostic results.

## Key terms

| Term | Meaning |
|---|---|
| POST | Power-On Self-Test; firmware checks during startup |
| BIOS | Basic Input/Output System; legacy system firmware |
| UEFI | Unified Extensible Firmware Interface; modern firmware standard |
| PSU | Power Supply Unit |
| ESD | Electrostatic Discharge |
| S.M.A.R.T. | Drive self-monitoring, analysis, and reporting technology |
| DIMM | Dual Inline Memory Module |
| BSOD | Blue Screen of Death; Windows stop-error screen |
---

# Day 1 — Tools for Troubleshooting: Practical Assignment
**CompTIA A+ section:** Troubleshooting and Helpdesk  
**Topic:** Tools for Troubleshooting  
**Theory:** 1 hour — overview of multimeters, POST cards and software diagnostics  
**Assignment status:** Not started  
**Scenario:** Prepare a read-only diagnostic baseline for the fictional Ahmedabad CA firm **Mehta & Rao Associates** using your own PC.

> **Important:** This is a diagnostic evidence-gathering exercise, not a repair exercise. Do not open the laptop, desktop PSU or power adapter. Do not buy tools. Do not run repair, format, clean, reset, stress-test or write/modify commands. Use only the built-in tools and commands specified below.

## Submission folder

Create a local folder named `mehta_rao_diag` and save the files listed in the tasks below. Suggested structure:

```text
mehta_rao_diag/
├── baseline_systeminfo.txt       # Windows
├── baseline_dxdiag.txt           # Windows
├── baseline_msinfo.txt           # Windows
├── storage_health.txt
├── battery_report.html           # Laptop / Windows
├── recent_errors.txt             # Windows
├── reliability_monitor.png       # Windows
├── baseline_linux.txt            # Linux alternative
└── diagnostic_index.txt
```

Use only the files that apply to your operating system and device. Do not create fake or empty evidence files for tools that do not apply.

---

## Task 1 — Create the system baseline reports

Save three read-only system reports from your own PC in `mehta_rao_diag`.

### Windows 11

Open PowerShell or Command Prompt. Change to your evidence folder first, or use full output paths.

**1. System information report**

```powershell
systeminfo | Out-File -FilePath .\baseline_systeminfo.txt -Encoding utf8
```

**2. DirectX diagnostic report**

Run:

```powershell
dxdiag /t .\baseline_dxdiag.txt
```

Wait for the report to finish writing before continuing.

**3. System Information report**

Run:

```powershell
msinfo32 /report .\baseline_msinfo.txt
```

Wait for the report to finish writing. The `/report` option creates a text report. You may also open System Information, use **File → Export**, and save a text report if preferred.

### Linux alternative

Save the output of the following read-only commands into one file named `baseline_linux.txt`:

```bash
{
  echo "===== lscpu ====="
  lscpu
  echo
  echo "===== free -h ====="
  free -h
  echo
  echo "===== lsblk ====="
  lsblk
} > baseline_linux.txt
```

### Privacy requirement

Before submitting any report, open it and replace your actual computer name, username and any serial number with `XXXX`. Also review the files for personal information, device identifiers, network details or other sensitive information and redact them where appropriate. Keep the original reports private; submit only redacted copies.

**Task 1 evidence:** Windows: `baseline_systeminfo.txt`, `baseline_dxdiag.txt`, `baseline_msinfo.txt`. Linux: `baseline_linux.txt`.

---

## Task 2 — Check storage and battery health

### Windows storage report

Open PowerShell and run this read-only command:

```powershell
Get-PhysicalDisk | Format-List FriendlyName,MediaType,HealthStatus,OperationalStatus | Out-File -FilePath .\storage_health.txt -Encoding utf8
```

Save the output as `storage_health.txt` inside `mehta_rao_diag`.

If the command returns no physical disks or incomplete information, preserve the command and its actual output/error message. Do not guess a health status.

### Windows laptop battery report

On a laptop, open PowerShell (use Administrator only if required) and run:

```powershell
powercfg /batteryreport /output .\battery_report.html
```

Save the generated `battery_report.html` in `mehta_rao_diag`. Review it for personal/device identifiers before sharing. Do not change power settings.

On a desktop PC, create `storage_health.txt` and add the line:

```text
Battery report: no battery — desktop system.
```

### Linux alternative

Run:

```bash
lsblk -d -o NAME,TYPE,SIZE,ROTA
```

Save the actual output in `storage_health.txt` or include it in `baseline_linux.txt`. Do not install a utility or run a repair command.

**Task 2 evidence:** `storage_health.txt` and, for a Windows laptop, `battery_report.html`.

---

## Task 3 — Review recent errors and Reliability Monitor

### Windows — last seven days

Open PowerShell and run this read-only command:

```powershell
Get-WinEvent -FilterHashtable @{LogName='System';Level=1,2;StartTime=(Get-Date).AddDays(-7)} -MaxEvents 20
```

Save the command and its actual output in `recent_errors.txt`. For example, you can capture it with:

```powershell
Get-WinEvent -FilterHashtable @{LogName='System';Level=1,2;StartTime=(Get-Date).AddDays(-7)} -MaxEvents 20 2>&1 | Out-File -FilePath .\recent_errors.txt -Encoding utf8
```

If no events match and PowerShell displays an error, keep that actual message as evidence. Do not invent events or replace the message with a statement that the system is error-free.

### Reliability Monitor screenshot

1. Press **Win + R**.
2. Enter `perfmon /rel` and press Enter.
3. Wait for Reliability Monitor to load.
4. Capture a screenshot showing the Reliability Monitor timeline and the visible reliability details.
5. Save it as `reliability_monitor.png` inside `mehta_rao_diag`.
6. Redact personal identifiers before submitting.

### Linux alternative

Run:

```bash
journalctl -p err -b --no-pager | tail -n 20
```

Save the command and its actual output in `recent_errors.txt` (or clearly label it in `baseline_linux.txt`). This shows error-priority journal entries from the current boot; it is not a seven-day Windows System event-log equivalent.

**Task 3 evidence:** Windows: `recent_errors.txt` and `reliability_monitor.png`. Linux: `recent_errors.txt`.

---

## Task 4 — Build the diagnostic index and ZIP submission

Create `diagnostic_index.txt` inside `mehta_rao_diag`.

### A. File inventory

List every file actually present in the folder and identify the tool or command that produced it. Example format:

```text
FILES AND SOURCE TOOLS
baseline_systeminfo.txt — systeminfo
baseline_dxdiag.txt — dxdiag /t
baseline_msinfo.txt — msinfo32 /report
storage_health.txt — Get-PhysicalDisk ... (or lsblk on Linux)
battery_report.html — powercfg /batteryreport (Windows laptop only)
recent_errors.txt — Get-WinEvent ... (or journalctl on Linux)
reliability_monitor.png — Reliability Monitor (perfmon /rel)
diagnostic_index.txt — manually prepared index
```

Delete or omit example lines for files you did not actually create. Do not list a missing file as completed.

### B. Evidence-based component status

Add one line each for CPU, RAM, storage, display and events. Mark each `OK` or `CHECK` and include a short quote copied exactly from one of your own report files.

Use this format, replacing the examples with your real evidence:

```text
CPU: OK/CHECK — Evidence: "quoted line from baseline report"
RAM: OK/CHECK — Evidence: "quoted line from baseline report"
Storage: OK/CHECK — Evidence: "quoted line from storage_health.txt"
Display: OK/CHECK — Evidence: "quoted line from baseline_dxdiag.txt or baseline_msinfo.txt"
Events: OK/CHECK — Evidence: "quoted line from recent_errors.txt"
```

Choose `OK` only when the report provides evidence that the relevant check passed or no issue was reported by that specific tool. Choose `CHECK` when the report shows a warning/error, the result is unavailable, or you cannot confidently interpret it. A tool's lack of a warning does not prove that hardware is perfect. For an empty event query, quote the actual no-match message and explain that no matching events were returned; do not claim that the entire PC has no problems.

### C. Required lab-only note

Add this exact line:

```text
PSU voltage: LAB ONLY - multimeter, not tested at home
```

Do not measure PSU voltage or adapter voltage at home for this assignment. Do not open a power supply or adapter.

### D. ZIP the folder

After checking that the reports are genuine and redacted:

1. Confirm that all applicable files are inside `mehta_rao_diag`.
2. Confirm that `diagnostic_index.txt` lists only files that really exist.
3. Right-click the folder and choose **Compress to ZIP file** (or **Send to → Compressed (zipped) folder**, depending on your Windows version).
4. Name the archive exactly `mehta_rao_diag.zip`.
5. Open the ZIP once to confirm that it contains the folder and the expected files.

**Task 4 evidence:** `diagnostic_index.txt` and `mehta_rao_diag.zip`.

---

## Safety, privacy and accuracy rules

- Use read-only diagnostic commands only.
- Do not use `chkdsk /f`, `Repair-Volume`, `diskpart clean`, format, reset, registry edits or any repair/cleanup option.
- Do not open the laptop, PSU or power adapter.
- Do not buy or borrow a multimeter or POST card for this exercise.
- PSU voltage is a theory/lab topic only; it is explicitly not tested at home.
- Replace computer name, username and serial numbers with `XXXX` before submitting.
- Review all reports and screenshots for personal information, device IDs, network details and account information.
- Do not fabricate output, event entries, health status, screenshots or index quotations.
- If a command is unavailable or returns an error, record the actual limitation honestly.

## Final submission checklist

- [ ] Created `mehta_rao_diag`.
- [ ] Saved all applicable baseline reports.
- [ ] Redacted computer name, username and serial numbers.
- [ ] Saved storage health output.
- [ ] Saved the Windows laptop battery report, or recorded no battery for a desktop.
- [ ] Saved recent error output or the genuine no-match message.
- [ ] Captured the Reliability Monitor screenshot on Windows.
- [ ] Created `diagnostic_index.txt` with file sources and five evidence-based status lines.
- [ ] Included the exact PSU lab-only note.
- [ ] Created and checked `mehta_rao_diag.zip`.
- [ ] Confirmed that no unsafe repair or hardware-opening step was performed.

## Completion record

**Status:** Not started  
**Date completed:** _Add only after the evidence has been created and reviewed._  
**Evidence review:** _Mark complete only after checking the files and ZIP._

This assignment is complete only when the actual diagnostic evidence has been collected, redacted, indexed and packaged. Adding this assignment document to GitHub does not mean the practical work has been completed.

---

# Day 2 — Diagnosing Hardware Failures: Practical Assignment

**CompTIA A+ section:** Troubleshooting and Helpdesk  
**Topic:** Common hardware failures, performance evidence, PSU rail tolerance and event-log investigation  
**Theory:** 30 minutes — common hardware issues and their symptoms  
**Practical:** 30 minutes — interpret supplied PSU readings and collect safe software diagnostics  
**Assignment status:** Not started  
**Scenario:** Diagnose three fictional support tickets for the Vadodara pharmacy chain **Sanjeevani Medico**, using your own PC for read-only performance and event evidence.

> **Important safety clarification:** The multimeter portion is a theory/lab simulation only. Do not connect probes to your PC, PSU, motherboard, wall outlet or power adapter. Do not open a PSU or any powered equipment. Use only the supplied voltage readings in Task 2. No physical electrical testing is required or permitted at home.

## Submission folder

Create a local folder named `sanjeevani_s2` and save the files below:

```text
sanjeevani_s2/
├── perf_idle.csv
├── perf_load.csv
├── psu_rail_check.xlsx
├── hardware_event_hunt.txt
├── sanjeevani_fault_register.csv
└── sanjeevani_s2.zip
```

Use the files that apply to your operating system. Do not invent missing output or create fake diagnostic evidence.

---

## Task 1 — Capture idle and normal-use performance logs

Capture two separate **60-sample** performance logs from your own PC.

### Windows

Open Command Prompt or PowerShell in the `sanjeevani_s2` folder.

**Idle capture**

1. Close unnecessary applications and leave the PC at the desktop without active work.
2. Run:

```cmd
typeperf "\Processor(_Total)\% Processor Time" "\Memory\Available MBytes" "\PhysicalDisk(_Total)\% Disk Time" -sc 60 -o perf_idle.csv
```

3. Wait for all 60 samples to finish. The output file must be `perf_idle.csv`.

**Normal-use capture**

1. Open a video and play it normally.
2. Open 10 browser tabs with ordinary pages. Do not run benchmarks, stress tests, downloads or other artificial workloads.
3. While the video plays and the tabs remain open, run:

```cmd
typeperf "\Processor(_Total)\% Processor Time" "\Memory\Available MBytes" "\PhysicalDisk(_Total)\% Disk Time" -sc 60 -o perf_load.csv
```

4. Wait for all 60 samples to finish. The output file must be `perf_load.csv`.

If you need to repeat a capture and the output file already exists, add `-y` to the command to overwrite it. Do not overwrite evidence you want to keep.

### Linux alternative

Use `vmstat` to capture 60 one-second samples for each condition:

**Idle:**

```bash
vmstat 1 60 > perf_idle.txt
```

**Normal use:** play a video and keep 10 browser tabs open, then run:

```bash
vmstat 1 60 > perf_load.txt
```

For Linux, use the two `.txt` files in the fault register instead of the Windows CSV files. Do not claim these files contain Windows-style per-disk counters; `vmstat` reports system memory, process, CPU and I/O statistics.

### Review your evidence

- Confirm that each capture contains the expected 60 samples (Windows may include a header and timestamp row in addition to the samples).
- Compare CPU activity, available memory and disk activity between idle and normal use where those counters are available.
- Record what the data actually shows. High activity is not automatically proof of a faulty component.
- If a counter is unavailable, preserve the real error/output and note the limitation. Do not invent values.

**Task 1 evidence:** Windows: `perf_idle.csv` and `perf_load.csv`. Linux: `perf_idle.txt` and `perf_load.txt`.

---

## Task 2 — Build the PSU rail tolerance spreadsheet

Create an Excel workbook named **`psu_rail_check.xlsx`** for a fictional Sanjeevani Medico billing PC.

This is a spreadsheet exercise using supplied readings only. **Do not take measurements on your own computer.**

Create a worksheet with these exact columns:

| Rail | Nominal_V | Reading_V | Min_V | Max_V | Result |
|---|---:|---:|---:|---:|---|
| +12V | 12.00 | 12.31 | formula | formula | formula |
| +12V | 12.00 | 11.28 | formula | formula | formula |
| +5V | 5.00 | 5.08 | formula | formula | formula |
| +5V | 5.00 | 4.71 | formula | formula | formula |
| +3.3V | 3.30 | 3.34 | formula | formula | formula |
| +3.3V | 3.30 | 3.10 | formula | formula | formula |

### Required formulas

Assuming the headers are in row 1 and the first reading is in row 2:

**Min_V (D2):**

```excel
=B2*0.95
```

**Max_V (E2):**

```excel
=B2*1.05
```

**Result (F2):**

```excel
=IF(AND(C2>=D2,C2<=E2),"PASS","FAIL")
```

Fill the three formulas down through row 7. Format voltage columns to show at least two decimal places. Keep the formulas in the workbook; do not type the calculated results manually.

### Validation

Your completed sheet must show exactly:

- **3 PASS**
- **3 FAIL**

The supplied readings are deliberately selected to produce that result using a ±5% tolerance around each nominal rail. If your result count differs, check the formulas and cell references. Do not alter the supplied readings to force a result.

**Task 2 evidence:** `psu_rail_check.xlsx`.

---

## Task 3 — Search the System event log for hardware-related events

Investigate the last 30 days of System events on your own PC. This is a read-only query. Do not clear or modify any event log.

### Windows

Run this PowerShell command:

```powershell
Get-WinEvent -FilterHashtable @{LogName='System';ProviderName='disk','Microsoft-Windows-WHEA-Logger','Microsoft-Windows-Kernel-Power';StartTime=(Get-Date).AddDays(-30)} -ErrorAction SilentlyContinue | Group-Object ProviderName,Id | Select-Object Count,Name
```

Save the command and its actual output in **`hardware_event_hunt.txt`**. You can capture it with:

```powershell
Get-WinEvent -FilterHashtable @{LogName='System';ProviderName='disk','Microsoft-Windows-WHEA-Logger','Microsoft-Windows-Kernel-Power';StartTime=(Get-Date).AddDays(-30)} -ErrorAction SilentlyContinue | Group-Object ProviderName,Id | Select-Object Count,Name | Out-File -FilePath .\hardware_event_hunt.txt -Encoding utf8
```

If no matching events are returned, add the exact note **`Zero events found`** under the command in the file. Do not interpret an empty result as proof that every hardware component is healthy.

### Linux alternative

Run:

```bash
journalctl -k --since "30 days ago" | grep -Ei 'i/o error|mce|hardware error'
```

Save the command and its actual output in `hardware_event_hunt.txt`. If no matching lines are returned, add **`Zero events found`** under the command. This is a kernel-log search and is not identical to the Windows provider-filtered query.

### Interpretation notes

- **Kernel-Power event ID 41** indicates that Windows detected the previous shutdown was not clean. It does not, by itself, identify the cause.
- **WHEA-Logger** events can report hardware errors; investigate the event details and hardware context before drawing a conclusion.
- **Disk** events may indicate storage or I/O problems; check the event details and correlate them with drive diagnostics.
- A provider/event count is a lead for investigation, not proof that a specific component must be replaced.

**Task 3 evidence:** `hardware_event_hunt.txt`.

---

## Task 4 — Create the fault register and package the evidence

Create **`sanjeevani_fault_register.csv`** with these exact columns:

```csv
Ticket_ID,Symptom,First_Tool,Command_Run,Evidence_File,Verdict
```

Add one row for each fictional support ticket:

| Ticket_ID | Symptom | First_Tool | Evidence_File |
|---|---|---|---|
| T1 | Random restarts under load | Windows Event Viewer / System log (or Linux kernel log) | `hardware_event_hunt.txt` |
| T2 | Slow terminal with disk at 100 percent | Performance Monitor counters (or Linux vmstat) | `perf_load.csv` (or `perf_load.txt`) |
| T3 | No display on power-on | POST indicators / monitor and cable checks | LAB ONLY |

### Register requirements

**T1 — Random restarts under load**

- Use `hardware_event_hunt.txt` as the evidence source.
- In the Verdict field, quote one real line from that file.
- If no matching events were found, write **`No fault found`** and quote the actual `Zero events found` line.
- If an event is present, describe it accurately. Do not claim that Kernel-Power 41 proves a PSU fault.

**T2 — Slow terminal with disk at 100 percent**

- Use `perf_load.csv` (or `perf_load.txt` on Linux) as the evidence source.
- In the Verdict field, quote one actual data line from the evidence file and explain what it indicates.
- If your PC does not show high disk activity or another relevant fault, write **`No fault found`** and quote a real evidence line. Do not fabricate a 100% reading.

**T3 — No display on power-on**

- This is a fictional ticket for a lab scenario; do not create a real no-display fault on your PC.
- Set `Command_Run` to exactly **`LAB ONLY`**.
- In the Verdict, list safe first checks such as monitor power/input, display cable and documented POST indicators. Do not open or probe powered equipment.

Use CSV quoting correctly for any verdict containing commas or quotation marks. The evidence quotation must be copied from the actual file, not invented.

### ZIP submission

When all applicable evidence files and the register are ready:

1. Review each file and remove personal identifiers or sensitive information.
2. Confirm the fault register points to files that actually exist.
3. Confirm the T1 and T2 quotations exactly match the evidence files.
4. Compress the session folder into **`sanjeevani_s2.zip`**.
5. Open the ZIP and confirm that it contains the expected files.

**Task 4 evidence:** `sanjeevani_fault_register.csv` and `sanjeevani_s2.zip`.

---

## Safety, privacy and accuracy rules

- Do not open a live or unplugged PSU; do not attempt internal PSU repair.
- Do not use a multimeter on your PC, PSU, motherboard, wall outlet or adapter for this assignment. Task 2 uses only the supplied fictional readings.
- Do not install or run stress-test tools. The video and browser tabs are ordinary-use activity only.
- Do not clear, edit or delete Windows Event Logs or Linux journal entries.
- Do not invent performance readings, event counts, faults, screenshots or evidence quotations.
- If a command or counter is unavailable, preserve the actual error and explain the limitation.
- Redact usernames, computer names, serial numbers, IP addresses and other personal identifiers before sharing logs.
- A log with no matching events means only that this query found no matching entries in the selected period; it does not certify that the PC is fault-free.

## Final submission checklist

- [ ] Created the `sanjeevani_s2` folder.
- [ ] Captured the 60-sample idle log.
- [ ] Captured the 60-sample normal-use log without stress-testing.
- [ ] Built `psu_rail_check.xlsx` with formulas for Min_V, Max_V and Result.
- [ ] Verified exactly three PASS and three FAIL in the spreadsheet.
- [ ] Saved the genuine 30-day event search output in `hardware_event_hunt.txt`.
- [ ] Created `sanjeevani_fault_register.csv` with all three tickets.
- [ ] Quoted real evidence lines in T1 and T2 verdicts.
- [ ] Marked T3 as LAB ONLY and did not create a real hardware fault.
- [ ] Redacted personal information.
- [ ] Created and checked `sanjeevani_s2.zip`.

## Completion record

**Status:** Not started  
**Date completed:** _Add only after the evidence has been collected and reviewed._  
**Evidence review:** _Mark complete only after checking the files, formulas, quotations and ZIP._

Adding this assignment to the study guide does not mean the practical work has been completed.

---

# Day 3 — BIOS and POST Troubleshooting: Practical Assignment

**CompTIA A+ section:** Troubleshooting and Helpdesk  
**Topic:** BIOS/UEFI, POST indicators, firmware messages and the boot chain  
**Theory:** 30 minutes — understand BIOS/UEFI and common POST errors  
**Practical:** 30 minutes — research and analyze POST indicators for your exact PC model  
**Assignment status:** Not started  
**Scenario:** Prepare a read-only firmware and boot record for the fictional Rajkot coaching institute **Gyan Setu Classes** using your own PC and its manufacturer's documentation.

> **Important:** This is a record-and-analysis exercise. Do not change firmware settings. Do not change boot order, firmware passwords, Secure Boot, TPM, storage/SATA mode or any other setting. Exit firmware setup using **Exit Discarding Changes**. Never share a photo or report that shows a serial number, asset tag, recovery key or other sensitive identifier.

## Submission folder

Create a local folder named `gyan_setu_s3`:

```text
gyan_setu_s3/
├── bios_snapshot.txt
├── setup_1_main.jpg
├── setup_2_boot.jpg
├── setup_3_hardware.jpg
├── post_code_reference.csv
├── post_tickets.csv
├── boot_chain_proof.txt
└── gyan_setu_s3.zip
```

Use only the files and commands applicable to your operating system and firmware. Do not create fake photos, manual entries, boot records or diagnostic codes.

---

## Task 1 — Create a read-only BIOS/UEFI snapshot

Record firmware information from your own PC for Gyan Setu Classes.

### Windows 11

Open PowerShell and run:

```powershell
Get-CimInstance Win32_BIOS | Format-List Manufacturer,SMBIOSBIOSVersion,ReleaseDate
```

Copy the actual output into **`bios_snapshot.txt`**.

Next:

1. Press **Win + R**, enter `msinfo32`, and press Enter.
2. In System Information, locate **BIOS Mode** and **Secure Boot State** under System Summary.
3. Copy those two exact lines into `bios_snapshot.txt`, along with the command output.
4. Record the date you collected the information.

Example layout (replace every placeholder with your real output):

```text
Gyan Setu Classes — BIOS/UEFI Snapshot
Collection date: YYYY-MM-DD

Command:
Get-CimInstance Win32_BIOS | Format-List Manufacturer,SMBIOSBIOSVersion,ReleaseDate

[Paste actual command output here]

From msinfo32 > System Summary:
BIOS Mode: [actual value]
Secure Boot State: [actual value]
```

### Linux alternative

Run the read-only firmware query:

```bash
sudo dmidecode -t bios
```

Save the actual output in `bios_snapshot.txt`. Review it carefully and redact serial numbers or identifying information. Linux distributions may also expose firmware mode through other system information, but do not install extra tools for this task.

### Capture the firmware setup screens

On Windows 11, use the supported recovery route:

1. Hold **Shift** while selecting **Restart**.
2. Select **Troubleshoot → Advanced options → UEFI Firmware Settings → Restart**.
3. Photograph the following screens using a phone, if those screens exist on your model:
   - `setup_1_main.jpg` — main/information screen.
   - `setup_2_boot.jpg` — boot information or boot options screen.
   - `setup_3_hardware.jpg` — hardware/diagnostic information screen.
4. Do not select or change any setting. If a screen is unavailable on your model, record **Not available on this model** in `bios_snapshot.txt`; do not substitute a different screen and label it as the requested one.
5. Exit using **Exit Discarding Changes**. Do not save changes.

If you cannot safely reach firmware setup, stop and record the limitation. Do not force a firmware menu or change settings to complete the assignment.

### Photo privacy check

Before saving or sharing each photo, inspect the entire screen. Crop or redact serial numbers, product keys, UUIDs, asset tags, QR codes and any other unique identifiers. Do not photograph or share a BitLocker recovery key. If safe redaction is not possible, do not submit that photo; explain why in `bios_snapshot.txt`.

**Task 1 evidence:** `bios_snapshot.txt` and the three safe setup photos, where available.

---

## Task 2 — Build a model-specific POST code reference

Create **`post_code_reference.csv`** with these exact columns:

```csv
Indicator_Type,Indicator,Meaning,First_Safe_Action,Manual_Page
```

### Use only your own PC maker's manual

1. Identify the exact manufacturer and model of your own PC from its system information or product documentation.
2. Visit the PC manufacturer's official support website.
3. Find the free user guide, maintenance/service guide or troubleshooting manual for that exact model.
4. Search within the manual for terms such as **beep code**, **diagnostic LED**, **POST**, **startup error**, **blink code** or **error message**.
5. Enter at least **8 genuine beep, LED or on-screen error entries** that the manual actually documents.
6. For every entry, record the indicator type, exact indicator/code, the manual's meaning, a safe first action consistent with the manual, and the printed page number or PDF page number.
7. If the manual has no relevant codes or does not explain a particular indicator, write **`NOT_IN_MANUAL`** in the relevant field. Do not use another manufacturer's code chart, generic internet lists or AI guesses to fill gaps.

### CSV layout and maker/model identification

Keep the required five-column header unchanged. Put a clearly labelled `MODEL_INFO` record as the first data row, using the Indicator_Type field to identify it and the Indicator/Meaning fields to record the manufacturer and exact model. Use `NOT_APPLICABLE` in First_Safe_Action and Manual_Page for this metadata row. Follow it with at least eight documented indicator entries when your manual provides them. If your exact manual documents fewer than eight, include every genuine entry and state that the manual contains fewer; never invent entries to reach eight.

Example structure only — do not copy these placeholders as diagnostic facts:

```csv
Indicator_Type,Indicator,Meaning,First_Safe_Action,Manual_Page
MODEL_INFO,"Maker: [your manufacturer]; Model: [your exact model]",Manual source: [manual title/version],NOT_APPLICABLE,NOT_APPLICABLE
[actual type],[exact documented indicator],[manual meaning],[safe action from manual],[page]
```

Do not guess what a beep sequence or LED colour means. Meanings differ across manufacturers and models, and even firmware vendors may use different patterns.

**Task 2 evidence:** `post_code_reference.csv` and the official manual title/source recorded in the CSV or in `bios_snapshot.txt`.

---

## Task 3 — Analyze the four Gyan Setu POST and boot tickets

Create **`post_tickets.csv`** with these exact columns:

```csv
Ticket_ID,Symptom,Matched_Row,First_Safe_Action,Escalate_To
```

Enter the four fictional tickets exactly as follows:

| Ticket_ID | Symptom |
|---|---|
| GS-1 | DRAM LED stays lit, no display |
| GS-2 | three short beeps then black screen |
| GS-3 | CMOS checksum error |
| GS-4 | No boot device found |

### Matching rules

- **Matched_Row:** Enter the actual data-row number in your `post_code_reference.csv` that documents the same indicator/message. If your exact manual does not document it, enter **`NOT_IN_MANUAL`**. Do not match a generic code from another manufacturer's manual.
- **First_Safe_Action:** Give a non-destructive action. Examples include checking the exact model manual, recording the message, checking the date/time and boot-device list without changing it, or checking the monitor and cable. Any physical inspection or reseating must be performed only after the PC is fully shut down, unplugged and handled with appropriate ESD precautions.
- **Escalate_To:** Identify the appropriate support route, such as the PC manufacturer's authorized service provider, the organization's hardware support team or a qualified technician.

### Ticket-specific guidance

**GS-1 — DRAM LED stays lit, no display**

Use the LED meaning only if your own model's manual documents it. Otherwise mark `NOT_IN_MANUAL`. Do not assume every DRAM LED pattern proves that a RAM module is defective.

**GS-2 — Three short beeps then black screen**

Beep codes are model/firmware-specific. Match the exact pattern only if your own PC maker's manual documents it. If not, use `NOT_IN_MANUAL` and escalate rather than guessing.

**GS-3 — CMOS checksum error**

This is a generic firmware message and may have several causes. A safe first step is to record the exact message and check the displayed date/time. Do not clear CMOS, load defaults or change firmware settings as part of this assignment. Consult the model manual and escalate if it persists.

**GS-4 — No boot device found**

This message does not automatically mean the drive has failed. Record the message and, without changing anything, inspect whether the expected drive appears in the firmware's storage/boot information. Do not change boot order, switch SATA mode, initialize a disk or modify boot configuration. Escalate if the expected drive is absent or the message persists.

All four tickets are fictional analysis exercises. Do not create faults on your own PC.

**Task 3 evidence:** `post_tickets.csv`.

---

## Task 4 — Save read-only boot-chain evidence

Create **`boot_chain_proof.txt`** to document the disk, partition and boot configuration currently visible to your operating system. These commands inspect configuration; they do not intentionally change it.

### Windows — Administrator PowerShell

Open PowerShell as Administrator and run each command:

**1. Disk layout**

```powershell
Get-Disk | Format-Table Number,FriendlyName,PartitionStyle
```

**2. Partition layout**

```powershell
Get-Partition | Format-Table DiskNumber,PartitionNumber,Type,Size
```

**3. Boot configuration enumeration**

```powershell
bcdedit /enum
```

Copy the commands and their actual output into `boot_chain_proof.txt`. Do not include identifiers or device details that should remain private; redact sensitive identifiers while preserving the relevant boot configuration information.

**Strict constraint:** Use `bcdedit /enum` only. Never use `bcdedit /set`, `/delete`, `/create` or any command that modifies the Boot Configuration Data store. Do not use DiskPart or change partitions.

### Linux alternative

Run:

```bash
lsblk -f
sudo efibootmgr
```

Save the actual command output in `boot_chain_proof.txt`. If `efibootmgr` is unavailable or the system is not booted in UEFI mode, record the actual limitation. Do not install software or change EFI boot entries.

### Interpret the evidence carefully

- Windows systems installed in UEFI mode commonly use a GPT system disk with an EFI System Partition (ESP).
- Check the actual `BIOS Mode`, disk `PartitionStyle`, partition types and boot entries from your own outputs.
- Do not claim that the PC uses UEFI/GPT unless the evidence supports it.
- A disk being GPT does not, by itself, prove that the current Windows session booted in UEFI mode.
- Do not change boot order, partitions or boot entries to make the evidence match an expected result.

**Task 4 evidence:** `boot_chain_proof.txt`.

---

## Safety, privacy and accuracy rules

- Record firmware settings only; do not change or save any BIOS/UEFI setting.
- Exit setup using **Exit Discarding Changes**.
- Never change boot order, firmware password, Secure Boot, TPM or SATA/storage mode.
- Never share a photo containing a serial number, product key, recovery key, UUID, asset tag or QR code.
- Use only the exact PC maker/model manual for POST code meanings. Use `NOT_IN_MANUAL` rather than guessing.
- Do not create a real hardware fault to reproduce a ticket.
- For any physical step, shut down and unplug the PC first and follow ESD precautions. Do not open a power supply.
- Use only read-only boot commands. Do not use `bcdedit /set` or other BCD modification commands.
- Do not change partitions, format drives, clear CMOS or modify EFI boot entries.
- Preserve actual command output and explain unavailable tools honestly.

## Final submission checklist

- [ ] Created the `gyan_setu_s3` folder.
- [ ] Saved the actual BIOS vendor/version/date output in `bios_snapshot.txt`.
- [ ] Added the actual BIOS Mode and Secure Boot State lines (Windows) or documented the Linux alternative.
- [ ] Captured and privacy-checked the three setup photos, or documented unavailable screens safely.
- [ ] Found the official manual for the exact PC model.
- [ ] Created `post_code_reference.csv` using only that manual and at least eight documented entries where available.
- [ ] Used `NOT_IN_MANUAL` wherever the manual does not document a code.
- [ ] Created `post_tickets.csv` with all four tickets and non-destructive actions.
- [ ] Saved actual read-only disk, partition and boot-enumeration output in `boot_chain_proof.txt`.
- [ ] Redacted sensitive identifiers from all files and photos.
- [ ] Created and checked `gyan_setu_s3.zip`.

## Completion record

**Status:** Not started  
**Date completed:** _Add only after the evidence has been collected and reviewed._  
**Evidence review:** _Mark complete only after checking the photos, model-specific manual entries, ticket matches and boot-chain output._

Adding this assignment to the study guide does not mean the practical work has been completed.

---

# Day 4 — Component-Specific Troubleshooting: Practical Assignment

**CompTIA A+ section:** Troubleshooting and Helpdesk  
**Topic:** RAM, storage and GPU/display diagnostics  
**Practical:** 1 hour — perform safe, evidence-based component checks and create a service ticket  
**Assignment status:** Not started  
**Scenario:** Prepare a diagnostic service record for the fictional Surat textile showroom **Rangoli Textiles**, terminal **RT-PC-04**, using your own PC for the actual read-only checks.

## Submission folder

Create a local folder named rangoli_s4:

~~~text
rangoli_s4/
├── ram_test_result.txt
├── disk_check.txt
├── gpu_health.txt
├── RT-2026-014.txt
└── rangoli_s4.zip
~~~

Do not fabricate diagnostic output or claim that a component failed unless your evidence supports that conclusion.

---

## Task 1 — Check RAM using Windows Memory Diagnostic

Run Windows Memory Diagnostic in **Standard** mode on your own PC.

### Windows

1. Save your work and close applications before starting.
2. Press **Win + R**, type mdsched.exe, and press Enter.
3. Select **Restart now and check for problems** only when you are ready for the PC to restart.
4. When the Windows Memory Diagnostic screen appears, confirm that the test is set to **Standard** mode. Do not change it to Extended.
5. Allow the test to finish and let Windows restart.
6. Sign in, open PowerShell as Administrator and run:

~~~powershell
Get-WinEvent -FilterHashtable @{LogName='System';ProviderName='Microsoft-Windows-MemoryDiagnostics-Results'} -MaxEvents 1 | Format-List TimeCreated,Id,Message
~~~

7. Save the command and its actual output in **ram_test_result.txt**.

Suggested file structure (replace the placeholder with the actual result):

~~~text
Rangoli Textiles — RAM Diagnostic
Test: Windows Memory Diagnostic
Mode: Standard
Command:
Get-WinEvent -FilterHashtable @{LogName='System';ProviderName='Microsoft-Windows-MemoryDiagnostics-Results'} -MaxEvents 1 | Format-List TimeCreated,Id,Message

[Paste actual output here]
~~~

If no result event is returned, record the actual PowerShell message or state that no result event was found. Do not write that RAM passed unless the event explicitly supports that conclusion. If the test has not completed, record **Test not completed**.

### Linux alternative

Run:

~~~bash
sudo dmidecode -t memory
~~~

Save the actual output in ram_test_result.txt, then add this exact line:

~~~text
memtest not run
~~~

This reports memory-module information; it does not test RAM for errors. Do not claim a memory test passed on Linux from this command.

**Task 1 evidence:** ram_test_result.txt.

---

## Task 2 — Perform a read-only storage check

Check the system drive without attempting repairs.

### Windows

Open **Command Prompt as Administrator** and run:

~~~cmd
chkdsk C:
~~~

Do not add /f, /r, /x or any repair option. Save the command and its actual output in **disk_check.txt**.

Next, open PowerShell as Administrator and run:

~~~powershell
Get-PhysicalDisk | Get-StorageReliabilityCounter | Format-List Temperature,Wear,ReadErrorsTotal,WriteErrorsTotal,PowerOnHours
~~~

Append the actual output to disk_check.txt. If a field is blank or the drive does not expose it, write **not exposed** beside that field. Do not estimate or fill in missing values.

Suggested file structure:

~~~text
Rangoli Textiles — Storage Diagnostic
Command 1: chkdsk C:
[Paste actual output]

Command 2:
Get-PhysicalDisk | Get-StorageReliabilityCounter | Format-List Temperature,Wear,ReadErrorsTotal,WriteErrorsTotal,PowerOnHours
[Paste actual output]

Unavailable fields:
[Identify fields that were blank or not exposed]
~~~

### Linux alternative

If smartctl is already installed, identify the correct disk first with lsblk, then run the read-only query using its actual device path:

~~~bash
sudo smartctl -H -A /dev/<disk>
~~~

Replace <disk> with the correct device name; do not copy the placeholder literally. If smartctl is not installed, do not install it for this assignment. Run:

~~~bash
lsblk
~~~

Save the actual output and state that detailed SMART health data was unavailable. Do not infer drive health from lsblk alone.

### Storage interpretation

- A clean chkdsk C: result is a read-only filesystem check; it is not a complete physical-drive health certification.
- Missing reliability counters are not proof of a healthy or faulty drive.
- If the output reports errors, preserve the exact message and describe it without claiming a cause that the output does not establish.

**Task 2 evidence:** disk_check.txt.

---

## Task 3 — Collect GPU and display-adapter evidence

Collect driver/device information and relevant System events for the fictional Rangoli Textiles billing PC.

### Windows

1. Open Command Prompt or PowerShell.
2. Run:

~~~cmd
dxdiag /t gpu_report.txt
~~~

3. Wait for the report to be generated.
4. Open gpu_report.txt and copy the complete **Display Devices** section and the **Notes** line(s) into your assignment file **gpu_health.txt**. Keep the actual device names and driver details, but redact personal identifiers.
5. Run this read-only PowerShell query for the last 30 days:

~~~powershell
Get-WinEvent -FilterHashtable @{LogName='System';ProviderName='Display';StartTime=(Get-Date).AddDays(-30)} -ErrorAction SilentlyContinue
~~~

6. Append the command and its actual output to gpu_health.txt.
7. If there are no matching Display events, add the exact line **Zero Display events** under the command.

Do not delete the generated gpu_report.txt until you have copied and checked the required sections. It is an intermediate source file; the four-file submission ZIP is based on the required assignment files.

### Linux alternative

Run:

~~~bash
lspci -k | grep -A3 -Ei 'vga|3d'
journalctl -k | grep -Ei 'gpu|drm'
~~~

Save both commands and their actual outputs in gpu_health.txt. If the event search returns no matching lines, add **Zero Display events** only if that is an accurate description of the search result. If a command is unavailable or access is denied, preserve the actual limitation.

### Interpretation notes

- Windows Display event **4101** means the display driver stopped responding and recovered. It is evidence of a driver timeout/recovery event, not automatic proof that the GPU hardware is defective.
- No matching Display events means only that this query found no matching entries; it does not prove the GPU is fault-free.
- Do not update, roll back, uninstall or reinstall any graphics driver for this assignment.
- Do not run a GPU stress test or benchmark.

**Task 3 evidence:** gpu_health.txt.

---

## Task 4 — Write the service ticket and package the evidence

Create **RT-2026-014.txt** for fictional terminal **RT-PC-04** at Rangoli Textiles.

Use the following structure:

~~~text
Ticket_ID: RT-2026-014
Customer: Rangoli Textiles
Device: RT-PC-04
Reported_Symptom: [Invent a fictional user-reported symptom]

RAM: [PASS/WARN/FAIL] — Command: [actual command] — Evidence: "[one exact line from ram_test_result.txt]"
STORAGE: [PASS/WARN/FAIL] — Command: [actual command] — Evidence: "[one exact line from disk_check.txt]"
DISPLAY: [PASS/WARN/FAIL] — Command: [actual command] — Evidence: "[one exact line from gpu_health.txt]"

Action: [Monitor/Repair/Replace]
Reason: [Explain the evidence supporting the action]
~~~

### Verdict rules

- **PASS:** Use only when the actual evidence supports a successful check.
- **WARN:** Use when evidence is incomplete, a field is unavailable, an event needs investigation, or the result is inconclusive.
- **FAIL:** Use only when the actual diagnostic evidence explicitly supports a failure.
- Every RAM, STORAGE and DISPLAY line must quote one exact, real line from its corresponding evidence file. Do not paraphrase inside the quotation marks.
- If a command failed, quote the actual error line and normally classify the result as WARN unless the evidence establishes a failure.
- On Linux, the RAM file must disclose **memtest not run**; do not mark RAM PASS on the basis of dmidecode.
- Do not label a GPU defective solely because a Display event 4101 occurred.
- The reported symptom may be fictional, but the diagnostic results and evidence quotations must come from your actual files.

### Choosing the final action

- **Monitor:** Appropriate when checks do not show a confirmed fault or the evidence is inconclusive and follow-up observation is reasonable.
- **Repair:** Use only when a specific repair is supported by the evidence and can be safely recommended; do not perform repairs as part of this assignment.
- **Replace:** Use only when evidence and appropriate confirmation support a failed component. Do not recommend replacement based on a guess.

### ZIP submission

1. Confirm that all four required files exist:
   - ram_test_result.txt
   - disk_check.txt
   - gpu_health.txt
   - RT-2026-014.txt
2. Check that every quoted line in the service ticket matches the source file exactly.
3. Remove personal identifiers, serial numbers and sensitive system details.
4. Compress the four files into **rangoli_s4.zip**.
5. Open the ZIP and verify its contents.

**Task 4 evidence:** RT-2026-014.txt and rangoli_s4.zip.

---

## Safety, privacy and accuracy rules

- Save your work before starting Windows Memory Diagnostic because the test requires a restart.
- Use Standard mode only.
- Keep storage checks read-only: use chkdsk C: without repair switches.
- Do not run chkdsk /f or chkdsk /r.
- Do not install diagnostic utilities or run stress tests/benchmarks.
- Do not update, roll back or uninstall graphics drivers.
- Do not invent readings, event records, component failures or evidence quotations.
- Redact serial numbers, usernames, computer names and other personal identifiers before sharing.
- If a result is missing or a field is not exposed, record that limitation honestly.

## Final submission checklist

- [ ] Created the rangoli_s4 folder.
- [ ] Ran Windows Memory Diagnostic in Standard mode and saved the actual result, or used the Linux alternative and recorded memtest not run.
- [ ] Ran the read-only storage checks and saved actual output.
- [ ] Recorded unavailable storage fields as not exposed.
- [ ] Saved the required GPU/display report sections and 30-day event query output.
- [ ] Created RT-2026-014.txt with RAM, STORAGE and DISPLAY verdicts.
- [ ] Verified all three ticket evidence quotations against the source files.
- [ ] Chose the final action based on evidence, not assumption.
- [ ] Redacted personal information.
- [ ] Created and checked rangoli_s4.zip.

## Completion record

**Status:** Not started  
**Date completed:** _Add only after the evidence has been collected and reviewed._  
**Evidence review:** _Mark complete only after checking all four files, the real quotations and the ZIP._

Adding this assignment to the study guide does not mean the practical work has been completed.

---

# Day 5 — Case Study Practical: Multi-Issue Hardware Support

**CompTIA A+ section:** Troubleshooting and Helpdesk  
**Topic:** Multi-ticket triage, shift handover, SLA tracking and shutdown-event evidence  
**Practical:** 1 hour  
**Assignment status:** Not started  
**Scenario:** You are supporting the fictional Gandhinagar BPO **NightOwl Connect**. Build a ticket workbook for a six-ticket incident queue and prepare a handover from Shift B to Shift C.

## Submission files

Create a folder named `nightowl_s5`:

~~~text
nightowl_s5/
├── nightowl_tickets.xlsx
├── evidence_NO-102.txt
├── shift_handover_B_to_C.txt
└── nightowl_s5.zip
~~~

Use fictional ticket details and timestamps in the workbook. The event evidence in `evidence_NO-102.txt` must come from your own PC. Do not invent system events.

## Task 1 — Build the ticket and SLA workbook

Create **`nightowl_tickets.xlsx`** with two sheets: **Tickets** and **SLA**.

### SLA sheet

Create this table in cells A1:B4:

| Priority | SLA_Hours |
|---|---:|
| P1 | 2 |
| P2 | 8 |
| P3 | 24 |

### Tickets sheet

Create these columns in row 1:

| Ticket_ID | Shift | Symptom | Priority | Logged_At | SLA_Due | Resolved_At |
|---|---|---|---|---|---|---|

Enter exactly six ticket IDs and the corresponding symptoms:

| Ticket_ID | Symptom |
|---|---|
| NO-101 | No display on power-on |
| NO-102 | Random restarts |
| NO-103 | Clicking sound from drive |
| NO-104 | Three beeps and no boot |
| NO-105 | Dead USB ports |
| NO-106 | Disk at 100 percent |

Requirements:

1. Distribute the six tickets across shifts **A, B and C**. Use at least one ticket per shift.
2. Assign a priority of P1, P2 or P3 to every ticket. Use at least **one P1, two P2 and one P3**.
3. Enter a valid date and time in every `Logged_At` cell.
4. Calculate `SLA_Due` with a formula that looks up the priority's SLA hours from the SLA sheet. In F2, use:

~~~excel
=E2+INDEX(SLA!$B$2:$B$4,MATCH(D2,SLA!$A$2:$A$4,0))/24
~~~

5. Fill the formula down through F7. Format Logged_At, SLA_Due and Resolved_At as date/time values.
6. Leave Resolved_At blank for now; you will complete exactly four tickets in Task 3.

Use sensible fictional timestamps and keep the workbook's date/time values consistent. Do not type the SLA due time manually.

**Task 1 evidence:** `nightowl_tickets.xlsx` with the Tickets and SLA sheets.

## Task 2 — Collect read-only restart evidence for NO-102

Use your own PC to collect available System event evidence for the random-restart investigation. The real PC evidence is a learning sample for the fictional ticket; do not claim that your PC is the BPO terminal.

### Windows

Open PowerShell and run:

~~~powershell
Get-WinEvent -FilterHashtable @{LogName='System';Id=41,1074,6008;StartTime=(Get-Date).AddDays(-30)} -ErrorAction SilentlyContinue | Group-Object Id | Select-Object Count,Name
~~~

Save the command and its actual output in **`evidence_NO-102.txt`**.

Then add a final line in this format, using the counts actually returned:

~~~text
Planned: n / Unexpected: n
~~~

For this assignment:
- **Planned** = count of event ID **1074**.
- **Unexpected** = count of event ID **41** plus count of event ID **6008**.
- If an event ID is absent from the grouped output, use zero for its count.
- Do not interpret event ID 41 or 6008 as proof of a specific hardware fault. They indicate an unexpected shutdown/restart condition, not its root cause.

Suggested evidence-file structure:

~~~text
Ticket reference: NO-102 — Random restarts
Device used for evidence: [Your own PC; redact its identifying name]
Date collected: [Date]

Command:
[Paste the exact command]

Actual output:
[Paste the actual output]

Planned: [1074 count] / Unexpected: [41 count + 6008 count]
~~~

### Linux alternative

Run:

~~~bash
last -x shutdown reboot
~~~

Save the actual output in `evidence_NO-102.txt`. Add a note that this is the Linux shutdown/reboot history and does not provide the same Windows event-ID breakdown. Do not invent Planned or Unexpected counts if the available output cannot reliably distinguish them; state **Not directly comparable from this command**.

**Task 2 evidence:** `evidence_NO-102.txt`.

## Task 3 — Create a formula-driven Summary and SLA breach scenario

Add a third sheet named **Summary** to `nightowl_tickets.xlsx`.

### A. Ticket count

Create a formula that counts the six ticket IDs in the Tickets sheet:

~~~excel
=COUNTA(Tickets!A2:A7)
~~~

The result must be **6**.

### B. Tickets per shift

Create a small summary table for shifts A, B and C. Use `COUNTIF` formulas referencing the Shift column in Tickets. Example for Shift A, where the shift label is in A2:

~~~excel
=COUNTIF(Tickets!$B$2:$B$7,A2)
~~~

Copy the formula for shifts B and C. The three shift counts must add up to six.

### C. Tickets per priority

Create a summary table for P1, P2 and P3. Use `COUNTIF` formulas referencing the Priority column in Tickets. Example, where the priority label is in D2:

~~~excel
=COUNTIF(Tickets!$D$2:$D$7,D2)
~~~

The results must reflect your six ticket records and satisfy the minimum priority mix from Task 1.

### D. SLA breaches

Count tickets that have a Resolved_At time later than their SLA_Due time, excluding unresolved tickets. Use:

~~~excel
=SUMPRODUCT(--(Tickets!G2:G7<>""),--(Tickets!G2:G7>Tickets!F2:F7))
~~~

Set fictional Resolved_At timestamps for **exactly four** of the six tickets. Keep the other two Resolved_At cells genuinely blank.

Choose the four resolution timestamps so that:
- Exactly **two** resolved tickets breach their SLA.
- Exactly **one** of those two breaches is a P1 ticket.
- The other two resolved tickets are completed on or before their SLA_Due time.
- The two unresolved tickets have no Resolved_At value.

The Summary sheet must calculate the result using formulas. Do not type totals or breach counts by hand. Verify that the Summary displays **6 tickets** and **2 SLA breaches**.

**Task 3 evidence:** Updated `nightowl_tickets.xlsx` with formula-driven Summary sheet.

## Task 4 — Prepare the Shift B to Shift C handover

Create **`shift_handover_B_to_C.txt`**.

Identify the two tickets whose Resolved_At cells are blank. List **exactly those two tickets**—no more and no fewer.

For each unresolved ticket, copy these values exactly from the Tickets sheet:
- Ticket_ID
- Priority
- SLA_Due

Add one next diagnostic step for each ticket, selected from the tools or diagnostic methods covered in this module. Make the next step specific to that ticket's reported symptom and safe to perform.

Suggested structure:

~~~text
NightOwl Connect — Shift B to Shift C Handover

Unresolved Ticket 1
Ticket_ID: [Copy from Tickets]
Priority: [Copy from Tickets]
SLA_Due: [Copy exact date/time from Tickets]
Next_Diagnostic: [One safe, relevant next diagnostic]

Unresolved Ticket 2
Ticket_ID: [Copy from Tickets]
Priority: [Copy from Tickets]
SLA_Due: [Copy exact date/time from Tickets]
Next_Diagnostic: [One safe, relevant next diagnostic]
~~~

Before saving, cross-check the handover against the workbook:
- Both listed tickets must have blank Resolved_At cells.
- No resolved ticket may appear in the handover.
- No unresolved ticket may be omitted.
- Ticket IDs, priorities and SLA due times must match the sheet exactly.

### ZIP submission

Include exactly these three deliverables in **`nightowl_s5.zip`**:
1. `nightowl_tickets.xlsx`
2. `evidence_NO-102.txt`
3. `shift_handover_B_to_C.txt`

Open the ZIP after creating it and verify that all three files are present.

**Task 4 evidence:** `shift_handover_B_to_C.txt` and `nightowl_s5.zip`.

## Accuracy and safety rules

- Use fictional ticket details and timestamps, but use genuine diagnostic output from your own PC.
- All commands in this assignment are read-only. Do not change system settings or attempt repairs.
- Do not create artificial restarts or deliberately trigger hardware faults.
- Do not treat Windows event IDs 41 or 6008 as proof of a specific failed component.
- Do not count missing event IDs as errors; use zero when no matching event is present.
- Keep exactly four Resolved_At cells populated and exactly two blank.
- Use formulas for SLA due times, shift totals, priority totals, ticket count and SLA breaches. Do not type calculated totals manually.
- The handover must contain exactly the two unresolved tickets and match the workbook.

## Final submission checklist

- [ ] Created `nightowl_tickets.xlsx` with Tickets and SLA sheets.
- [ ] Added NO-101 through NO-106 with all six required symptoms.
- [ ] Distributed tickets across shifts A, B and C.
- [ ] Applied the required minimum priority mix.
- [ ] Calculated SLA_Due using the SLA lookup formula.
- [ ] Collected actual restart evidence in `evidence_NO-102.txt`.
- [ ] Added the Planned/Unexpected line using the defined event counts, or documented the Linux limitation.
- [ ] Added the Summary sheet with formulas only.
- [ ] Filled Resolved_At for exactly four tickets.
- [ ] Verified exactly two SLA breaches, including one P1 breach.
- [ ] Verified Summary shows 6 tickets and 2 breaches.
- [ ] Listed exactly the two unresolved tickets in the handover.
- [ ] Checked the handover values against the workbook.
- [ ] Created and checked `nightowl_s5.zip`.

## Completion record

**Status:** Not started  
**Date completed:** _Add only after the workbook, evidence and handover have been completed and reviewed._  
**Evidence review:** _Mark complete only after checking the formulas, counts, two unresolved tickets and ZIP contents._

Adding this assignment to the study guide does not mean the practical work has been completed.
