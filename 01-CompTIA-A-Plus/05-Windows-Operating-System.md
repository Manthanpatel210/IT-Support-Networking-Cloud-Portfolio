# Windows Operating System — Fundamentals and Troubleshooting

**Study guide:** 25 interview questions with model answers  
**Learning status:** Study guide added; learning in progress

## Day 5: Operating System Information and Settings

**Topic:** Operating system information, Windows, Linux and macOS  
**Practical:** System information collection and safe OS settings adjustment  
**Scenario:** Kalpana Cyber Cafe, Surat (fictional)

### Learning objectives

Collect basic system information from Windows, Linux and macOS; identify firmware boot mode and Secure Boot state; and practise changing selected Windows regional and power settings while recording and restoring the original configuration.

### Practical assignments

Use your own Windows PC for Tasks 1 and 4. Use your own or an authorised TOPS lab Linux PC for Task 2. Use a Mac owned by you or your family, or an authorised TOPS lab Mac, for Task 3. These information-gathering commands are intended to be read-only. Do not install an operating system or software as part of this exercise.

#### 1. Capture Windows system information

Create **`win_systeminfo.txt`** and **`win_msinfo.txt`** for the fictional Kalpana Cyber Cafe.

1. Open Command Prompt and run:

```cmd
systeminfo > win_systeminfo.txt
```

2. Open **System Information** by running `msinfo32`.
3. In **System Summary**, locate **BIOS Mode** and **Secure Boot State**. Record the exact values shown (for example, UEFI/Legacy and On/Off/Unsupported) as the **first two lines** of `win_msinfo.txt`, followed by the report.
4. Generate the report from Command Prompt:

```cmd
msinfo32 /report win_msinfo.txt
```

Because the report command writes to the target file, generate the report first and then insert the two labelled values at the top. Wait for the report to finish; it may take a minute.
5. Open both files and confirm they contain the expected information. Replace your actual computer name with **LABPC** and your username with **student** wherever either appears. Review the rest of the report for personal details before publishing.

Example first two lines (replace the example values with your actual results):

```text
BIOS Mode: [actual value]
Secure Boot State: [actual value]
```

Do not assume Secure Boot is enabled just because the PC uses UEFI. Record what System Information actually reports. If the field is unavailable, state that rather than guessing.

#### 2. Capture Linux system information

On your own Linux PC or an authorised TOPS lab Linux PC, create **`linux_os_report.txt`**. Run each command and place its command line followed by its actual output in the file:

```bash
cat /etc/os-release
uname -r
lscpu
free -h
lsblk
ip -br addr
```

The commands report distribution/release information, kernel version, CPU details, memory, block devices and network interface addresses. They are intended for inspection and do not install or change software.

**Constraints and privacy:**
- Run these read-only commands only. Do not install Linux or packages on your own PC for this task.
- If you do not have Linux access, book a TOPS lab slot.
- Review the output before publishing. Redact usernames, internal IP addresses, MAC addresses, disk identifiers, mount paths or other information that could expose private systems.
- Do not invent output. If a command is unavailable in the lab environment, record that fact and ask the supervisor.

#### 3. Create a macOS information sheet

On a Mac owned by you or your family, or an authorised TOPS lab Mac, open **Terminal** and run:

```bash
sw_vers
system_profiler SPSoftwareDataType SPHardwareDataType
```

Save the command lines and actual output in **`macos_info_sheet.txt`**. Review the output and replace the Mac serial number and username with **REDACTED** before submission.

If no Mac is available, use Apple's free online macOS User Guide to create the same information sheet from documented information. Clearly mark every line **documented, not tested** and cite the Apple guide page/title used. Do not present researched specifications as command output or as a hands-on test.

**Important constraint:** Never install macOS on non-Apple hardware or in a virtual machine for this exercise. Do not use someone else's Mac without permission.

#### 4. Adjust and restore three Windows settings

Create **`os_settings_proof.txt`**. This task changes your Windows user culture and AC power-plan idle settings. Record the original values first, make the requested changes, verify them, then restore the original configuration.

**A. Record original settings**

Open PowerShell. Record the current user culture:

```powershell
Get-Culture
```

Note the culture name (for example, `en-US`) so you can restore it exactly. Then record the current power-plan settings:

```powershell
powercfg /query SCHEME_CURRENT SUB_VIDEO VIDEOIDLE
powercfg /query SCHEME_CURRENT SUB_SLEEP STANDBYIDLE
```

Record both the **AC** and **DC** values shown for each setting. Do not proceed if you cannot identify the original values. Save the before-values in `os_settings_proof.txt`.

**B. Set the requested cyber-cafe baseline**

Set the current user's culture to English (India):

```powershell
Set-Culture en-IN
```

This changes regional formatting for the current user; it does not change the Windows display language or keyboard layout. Open a **new PowerShell window** and verify:

```powershell
Get-Culture
```

Set the display to turn off after 10 minutes on AC power and the computer to sleep after 30 minutes on AC power:

```powershell
powercfg /setacvalueindex SCHEME_CURRENT SUB_VIDEO VIDEOIDLE 600
powercfg /setacvalueindex SCHEME_CURRENT SUB_SLEEP STANDBYIDLE 1800
powercfg /setactive SCHEME_CURRENT
```

Verify both settings:

```powershell
powercfg /query SCHEME_CURRENT SUB_VIDEO VIDEOIDLE
powercfg /query SCHEME_CURRENT SUB_SLEEP STANDBYIDLE
```

Record the after-values in `os_settings_proof.txt`. Confirm the AC values correspond to 600 seconds (10 minutes) and 1800 seconds (30 minutes). Confirm the DC/battery values remain unchanged.

**C. Restore your original settings**

Restore the original user culture using the exact culture name recorded in Step A, for example:

```powershell
Set-Culture en-US
```

Replace `en-US` with your actual original value. Open a new PowerShell window and verify with `Get-Culture`.

Restore the original **AC** values for both `VIDEOIDLE` and `STANDBYIDLE` using the same `powercfg /setacvalueindex` commands and the original numeric values you recorded. Then run:

```powershell
powercfg /setactive SCHEME_CURRENT
powercfg /query SCHEME_CURRENT SUB_VIDEO VIDEOIDLE
powercfg /query SCHEME_CURRENT SUB_SLEEP STANDBYIDLE
```

Record the restored values in `os_settings_proof.txt`. Do not change the DC/battery values at any point. If your PC is managed by an organisation and policy blocks a change, do not bypass the policy; record the restriction and ask the administrator.

### Submission checklist

- [ ] `win_systeminfo.txt` — Windows `systeminfo` output with computer name/user details replaced as instructed.
- [ ] `win_msinfo.txt` — System Information report with BIOS Mode and Secure Boot State as the first two lines.
- [ ] `linux_os_report.txt` — six Linux commands, each followed by actual output, or a documented lab-access limitation.
- [ ] `macos_info_sheet.txt` — actual Mac command output with serial/username redacted, or clearly labelled documented-not-tested research.
- [ ] `os_settings_proof.txt` — original values, requested test values and verified restored values for culture and power settings.

### Safety, privacy and accuracy rules

- Do not install Windows, Linux or macOS as part of this assignment.
- Do not install software or packages on your own PC to obtain Linux output.
- Never install macOS on non-Apple hardware or in a VM.
- Record actual values; never invent BIOS mode, Secure Boot state, hardware details or command output.
- Replace the Windows computer name and username with the requested placeholders, and redact Mac serial number/username.
- Linux network and storage output may expose private details; review and redact before public upload.
- Record original culture and power settings before changing them, and restore them after testing.
- Change only AC power-plan values; leave battery/DC values unchanged.
- This section documents the assignment only. It does not mean the practical work has been completed.

---

## 1. What is an operating system, and what does Windows do?
An operating system manages computer hardware and provides services for applications and users. Windows manages CPU, memory, storage, devices, files, networking, and accounts, while providing a graphical interface and administration tools.

## 2. What is the difference between Windows 10 and Windows 11?
They are different releases of Microsoft's desktop operating system. Windows 11 has a redesigned interface and updated hardware and security requirements, including TPM 2.0 and supported processors. Check Microsoft's current compatibility requirements before upgrading a device.

## 3. What is the difference between a local account and a Microsoft account?
A local account is managed on an individual Windows device. A Microsoft account is an online identity that can connect Windows sign-in with Microsoft services and supported synchronization. Organizations may instead use managed work or school identities, such as Microsoft Entra ID accounts.

## 4. What is the purpose of Device Manager?
Device Manager lists hardware detected by Windows and shows driver and device status. Technicians use it to inspect error codes, update or roll back drivers, and enable or disable devices. A warning icon is a clue; inspect the device properties and error code before acting.

## 5. What is a device driver?
A device driver is software that allows Windows to communicate with hardware such as graphics cards, printers, network adapters, and audio devices. Incorrect, outdated, corrupted, or incompatible drivers can cause errors or instability. Prefer Windows Update or the computer/device manufacturer's official support site.

## 6. How would you troubleshoot a device that is not working in Windows?
Ask what changed and record the symptom. Check power, cables, ports, and whether the device works elsewhere. Inspect Device Manager and its error code, install an appropriate trusted driver, or roll back a recently changed driver if justified. Restart, retest, document the result, and escalate if needed.

## 7. What is Task Manager, and when would you use it?
Task Manager displays running applications, processes, startup applications, and resource usage. It helps investigate slow or unresponsive computers by showing CPU, memory, disk, and network use. Do not end an unfamiliar process without understanding its purpose, as this may cause data loss or affect Windows.

## 8. What is Event Viewer?
Event Viewer displays logs generated by Windows and applications, including Application, Security, and System logs. Technicians can use timestamps, event sources, IDs, and severity to investigate crashes, service failures, driver problems, and unexpected shutdowns. An error entry is evidence to investigate, not automatically the root cause.

## 9. What is Disk Management?
Disk Management is a Windows utility for viewing and managing disks, partitions, and volumes. It can assign drive letters, create or delete volumes, and format partitions. These operations can destroy data, so confirm the correct disk and obtain approval before making changes.

## 10. What is the difference between a partition and a file system?
A partition is a defined section of a physical storage device. A file system organizes files and folders within a formatted volume. Common Windows file systems include NTFS, exFAT, and FAT32. A disk can contain multiple partitions.

## 11. What is NTFS, and why is it commonly used in Windows?
NTFS (New Technology File System) supports permissions, journaling, large files and volumes, and other management features. It is commonly used for Windows system and data volumes. exFAT is useful for removable storage shared across systems; FAT32 has broad compatibility but file-size limitations.

## 12. How would you troubleshoot a Windows PC that is running slowly?
Ask when the slowdown began and whether it affects all applications. Use Task Manager to inspect CPU, memory, disk, and network usage. Check free storage, startup apps, updates, security scans, Event Viewer, and Reliability Monitor. Check drive and memory health if symptoms point to hardware. Change one thing at a time and retest.

## 13. What is Windows Update?
Windows Update delivers supported Windows security fixes, quality improvements, feature updates, and some drivers. Updates help maintain security and reliability. In managed workplaces, IT policies may control deployment. Before a major update, check compatibility, storage, backup status, and change procedures.

## 14. What is Safe Mode?
Safe Mode starts Windows with a limited set of drivers and services. It can help isolate problems caused by third-party drivers, applications, or startup components. If the issue disappears in Safe Mode, that narrows the investigation but does not prove the cause.

## 15. What is System Restore?
System Restore can return selected system files, drivers, registry settings, and installed programs to an earlier restore point. It can help reverse a problematic system change. It is not a substitute for backing up personal files, and its impact should be explained before use.

## 16. What is the difference between a backup and a restore point?
A backup is a separate copy of data or system information intended for recovery after loss or corruption. A restore point records selected Windows system state so supported system changes can be reversed. Restore points are not full backups of personal documents.

## 17. What is User Account Control (UAC)?
UAC prompts for permission or administrator credentials when an action requires elevated privileges. It helps prevent unauthorized system-level changes. Users should approve prompts only when they understand and trust the action. Disabling UAC to avoid prompts weakens security.

## 18. What is the difference between a standard user and an administrator?
A standard user can perform everyday tasks but has limited ability to make system-wide changes. An administrator can install software, change system settings, manage accounts, and perform other elevated actions. The principle of least privilege recommends using standard accounts for routine work.

## 19. How would you troubleshoot a Windows computer that cannot connect to the internet?
Check Wi-Fi/Ethernet status, cables, airplane mode, and network equipment. Determine whether other devices are affected. Inspect adapter status and IP settings. Use ipconfig /all to view configuration, ping to test reachability, tracert to inspect a route, and nslookup to investigate DNS. Check VPN, proxy, firewall, and workplace policies before changing settings.

## 20. What are Command Prompt and PowerShell?
Command Prompt is a traditional Windows command-line shell. PowerShell is a more extensive shell and scripting environment designed for administration and automation; it works with structured objects as well as commands. Understand a command and its effects before running it, especially with administrator privileges.

## 21. Name useful Windows commands for basic troubleshooting.
- ipconfig — displays network configuration; /all provides more detail.
- ping — tests basic IP reachability.
- tracert — shows the network path toward a destination.
- nslookup — queries DNS information.
- sfc /scannow — checks and attempts to repair protected Windows system files.
- DISM /Online /Cleanup-Image /RestoreHealth — checks and repairs the Windows component store using supported repair sources.
- chkdsk — checks a file system and can attempt repairs with selected options.

Use repair commands only when appropriate, with suitable permissions and backups. Some operations take time or require a restart.

## 22. What would you do if Windows fails to start?
Record the exact error and recent changes. Disconnect unnecessary peripherals. Check whether firmware detects the system drive. Use Windows Recovery Environment and consider Startup Repair. If appropriate, try Safe Mode, System Restore, or uninstalling a problematic update. Check storage and memory if indicated. Protect user data before reset, reinstall, or disk operations, and escalate if recovery fails.

## 23. What is BitLocker?
BitLocker is a Windows drive-encryption feature that helps protect data if a device or drive is lost or accessed without authorization. Recovery may require a recovery key. Follow approved organizational procedures for storing and retrieving keys; never put recovery keys in public tickets or unapproved channels.

## 24. A user cannot print from a Windows computer. How would you troubleshoot it?
Check printer power, paper/toner, error indicators, and connection. Confirm the correct printer is selected and not paused or offline. Inspect the print queue, verify the model-specific driver, and test from another application or device. Restart the Print Spooler only when appropriate and permitted. Record the outcome.

## 25. How would you use an AI assistant to troubleshoot a Windows issue safely?
An AI assistant can explain error messages, suggest diagnostic steps, and help interpret non-sensitive log excerpts. Provide relevant Windows version, device model, exact error text, and steps already tried, but remove passwords, recovery keys, personal information, and confidential company data. Verify advice against Microsoft documentation and organizational procedures. Understand commands before running them, back up data, and obtain approval for risky changes. AI suggestions are hypotheses, not proof.

## Visual study aid

![Windows support tools and their uses](images/windows-support-tools.svg)

---

## Practical lab ideas
Only mark a lab complete after performing it and recording the actual result.

1. Explore Task Manager and record resource usage while opening applications.
2. Inspect device status in Device Manager without changing drivers.
3. Open Event Viewer and locate recent System and Application events.
4. Inspect partitions and file systems in Disk Management; do not format or delete anything in this observation lab.
5. Run ipconfig /all, ping, and nslookup; remove private details from saved output.
6. Check Windows Update status on a test device.
7. Explore Windows Recovery Environment in a virtual machine.
8. Practise a safe driver troubleshooting workflow on a test device.

## Key terms

| Term | Meaning |
|---|---|
| OS | Operating System |
| UAC | User Account Control |
| NTFS | New Technology File System |
| WinRE | Windows Recovery Environment |
| UEFI | Unified Extensible Firmware Interface |
| BitLocker | Windows drive-encryption feature |
| DHCP | Dynamic Host Configuration Protocol |
| DNS | Domain Name System |
| SFC | System File Checker |
| DISM | Deployment Image Servicing and Management |

## Safety reminders
- Use a test PC or virtual machine for practice whenever possible.
- Back up important data before recovery, reset, partition, or repair operations.
- Do not run commands you do not understand, especially elevated or destructive commands.
- Use official Microsoft and device-manufacturer documentation.
- Follow organizational security, privacy, and change-management policies.
