# Day 1 Assignment — Tools for Troubleshooting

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
