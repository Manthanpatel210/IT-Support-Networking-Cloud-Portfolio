# CompTIA A+ — Peripherals and Power Supply

**Course section:** CompTIA A+  
**Module:** Peripherals and Power Supply  
**Progress:** Study guide added; learning in progress  
**Source:** Questions supplied by the learner. These model answers are study guidance, not a claim of exam completion or certification.

## Visual study aid

![Common computer peripheral types and connections](images/peripheral-types.svg)

![How UPS and PSU power paths differ](images/power-path.svg)

---

## Day 1: Overview of Peripherals

**Theory:** 1 hour  
**Scenario:** Shree Krishna Medical Store, Maninagar (fictional)

### Learning objectives

Understand the purpose of common computer peripherals, including keyboards, mice, displays, webcams, headsets, printers and scanners. Identify common connection interfaces such as USB-A, USB-C, HDMI, 3.5 mm audio, Bluetooth and Wi-Fi. Distinguish input, output and imaging devices.

### Practical assignments

Complete the following tasks using your own Windows 11 PC or laptop and equipment you are authorised to use. Record actual observations only; do not invent devices, interfaces, scan results or command output.

#### 1. Create a peripheral inventory

Create **`medical_store_peripherals.csv`** for the fictional Shree Krishna Medical Store. Inventory at least four peripherals physically present and attached to your own PC or laptop, for example a keyboard, mouse, display, webcam, headset or printer.

Use these exact CSV columns:

```csv
device_name,interface,type
```

- **device_name:** Use the device name shown in Device Manager where available.
- **interface:** Record the actual connection, such as USB-A, USB-C, HDMI, 3.5 mm, Bluetooth or Wi-Fi.
- **type:** Classify each device as input, output or imaging.
- In Windows, open **Device Manager > View > Devices by connection** to inspect the device connection tree. Confirm the physical connection from the cable, device specifications or system documentation where the exact connector is not shown.
- List only devices that are physically present and connected. Do not add hypothetical store equipment to the inventory.

#### 2. Test the webcam

Use the Windows **Camera** app to:

1. Take one photo of a plain wall and save it as **`cam_photo.jpg`**.
2. Record a 10-second video of the same plain wall and save it as **`cam_clip.mp4`**.
3. Save the output of this PowerShell command as **`cam_driver.txt`**:

```powershell
Get-PnpDevice -Class Camera -PresentOnly | Format-List FriendlyName,Status,InstanceId
```

If the Camera class returns no device, try:

```powershell
Get-PnpDevice -Class Image -PresentOnly | Format-List FriendlyName,Status,InstanceId
```

**Privacy:** Keep faces and other people out of the photo and video. Before publishing `cam_driver.txt` in a public repository, review and redact any serial numbers or unique hardware identifiers in `InstanceId`. Do not claim the webcam works unless you have successfully captured and checked both files.

#### 3. Test Microsoft Print to PDF

In Windows, open **Settings > Bluetooth & devices > Printers & scanners**, select **Microsoft Print to PDF**, and open its available printer properties/options. If the virtual printer exposes **Print Test Page**, use it and save the resulting document as **`test_page.pdf`**.

Then run this PowerShell command and save its output as **`printer_info.txt`**:

```powershell
Get-Printer -Name "Microsoft Print to PDF" | Format-List Name,DriverName,PortName,PrinterStatus
```

Microsoft Print to PDF is a virtual printer: it creates a PDF file rather than printing on paper. If Windows does not offer a test-page option for this virtual printer, do not invent a result or substitute a physical printer without recording the difference. Instead, create a simple one-page test document and print it to Microsoft Print to PDF, saving the output as `test_page.pdf`; note in your report that you used a document-print test.

#### 4. Scan a fictional invoice at two resolutions

Create a one-page fictional invoice titled **“Shree Krishna Medical Store - Invoice 001”**. Use a scanner you own or an authorised scanner at the TOPS lab.

- Scan the invoice at **150 dpi** and save it as **`invoice_150.jpg`**.
- Scan the same invoice at **300 dpi** and save it as **`invoice_300.jpg`**.
- Compare both files in File Explorer and record their file sizes. The 300 dpi file will often be larger, but actual file size also depends on image content, colour mode, compression and scanner settings.
- Use the scanner's own utility or Windows Fax and Scan, where supported.

**Privacy:** Scan only the fictional invoice you created. Never scan an identity card, passport, real customer record or real bill. If you do not have access to a scanner, arrange an authorised TOPS lab session; do not create simulated scans and present them as real scanner output.

### Submission checklist

Your session folder should contain these eight deliverables:

- [ ] `medical_store_peripherals.csv`
- [ ] `cam_photo.jpg`
- [ ] `cam_clip.mp4`
- [ ] `cam_driver.txt`
- [ ] `test_page.pdf`
- [ ] `printer_info.txt`
- [ ] `invoice_150.jpg`
- [ ] `invoice_300.jpg`

After checking that all eight files are present and open correctly, place them in **`peripherals_overview_pack.zip`** for submission. Keep an unredacted copy of any diagnostic output private; upload only a reviewed, privacy-safe version to a public GitHub repository.

**Evidence rule:** This section documents the assignment only. Mark practical work as complete only after the files have actually been created and checked.

---

## Day 2: Power Supply Systems

**Theory:** 30 minutes  
**Practical:** 30 minutes  
**Scenario:** Dr. Patel's Dental Clinic, Satellite, Ahmedabad (fictional)

### Learning objectives

Understand the basics of a computer's switched-mode power supply (SMPS/PSU) and an uninterruptible power supply (UPS). Identify common internal desktop power connectors and understand how battery health and safe-shutdown settings affect laptop power management.

### Practical assignments

Complete the tasks using your own laptop and, only where authorised, a TOPS lab desktop. Record actual label values and command output. Do not estimate or invent hardware details.

#### 1. Create a laptop power profile

Create **`laptop_power_profile.txt`** for the fictional clinic. Record the following information from your own laptop:

- Charger label: input voltage range, output voltage (V), output current (A) and rated output power (W).
- Calculate charger output power using **watts = output volts × output amps**. If the charger lists multiple output profiles, record each profile and identify which one applies to your laptop; do not add the profiles together.
- Battery design capacity and full charge capacity from a Windows battery report.
- Calculate battery wear percentage:

\[
\text{Wear \%} = \frac{\text{Design capacity} - \text{Full charge capacity}}{\text{Design capacity}} \times 100
\]

Generate the report in PowerShell or Command Prompt:

```powershell
powercfg /batteryreport /output battery_report.html
```

Open `battery_report.html` and find **DESIGN CAPACITY** and **FULL CHARGE CAPACITY** in the battery information section. Use the same units (normally mWh) for both values. If the report does not contain these values, record them as unavailable rather than guessing.

**Laptop requirement:** This task requires a laptop. If you only have a desktop, use an authorised TOPS lab laptop. Do not publish battery report details that reveal personal usage history; record only the required capacity values in your text file.

#### 2. Build a labelled desktop PSU connector map

Create **`psu_connector_map.pdf`** using photos of your own desktop or an authorised TOPS lab desktop.

Before taking photos, shut the desktop down fully, switch off and unplug the mains power cord, and follow the lab's supervision and equipment-handling rules. Only open the computer case if you are authorised and competent to do so. Never open the PSU housing itself.

In the PDF:

- Label the **24-pin ATX** motherboard power connector, if present.
- Label the **CPU 4+4-pin (EPS)** power connector, if present.
- Label **SATA power** connectors, if present.
- Label **PCIe power** connectors, if present.
- For each connector actually visible, state what component it powers.
- Include the wattage printed on the PSU's external rating label.

Use clear photos and arrows/callouts. If a connector is absent or not visible, state **not present / not visible**; do not draw it as if it were installed. Photograph the PSU's outside label and cables only.

**Electrical safety:** Never open the PSU enclosure. Internal capacitors can retain dangerous voltages, and mains voltage can cause fatal injury. Do not touch exposed circuitry or attempt live testing. If you are not authorised to open the desktop case, ask the lab supervisor to provide safe photographs or demonstrate the connectors.

#### 3. Review and test a battery shutdown policy

This task changes Windows power-plan settings. First record the existing values so that you can restore them exactly after the exercise. Run the following in an elevated PowerShell or Command Prompt window while the laptop is connected to its battery-capable power plan:

```powershell
powercfg /query SCHEME_CURRENT SUB_BATTERY
```

Save the original query output privately before making changes. Then, if your laptop and organisation policy permit, set the low-battery threshold to 20% and critical-battery threshold to 7%, with the critical action set to shutdown:

```powershell
powercfg /setdcvalueindex SCHEME_CURRENT SUB_BATTERY BATLEVELLOW 20
powercfg /setdcvalueindex SCHEME_CURRENT SUB_BATTERY BATLEVELCRIT 7
powercfg /setdcvalueindex SCHEME_CURRENT SUB_BATTERY BATACTIONCRIT 3
powercfg /setactive SCHEME_CURRENT
powercfg /query SCHEME_CURRENT SUB_BATTERY
```

Save the final query output as **`ups_policy_proof.txt`**. Windows may display the values in hexadecimal; for example, decimal 20 is shown as `0x00000014`.

**Important clarification:** Setting `BATLEVELLOW` changes the low-battery threshold; it does not by itself guarantee a visible warning notification. The low-battery action and notification behaviour can depend on the existing power-plan settings and Windows configuration. Inspect the full query output and record what is actually configured. Do not change additional actions unless the task specifically requires it.

**Restore the original settings:** After capturing the proof, use the original values recorded in your first query to restore the DC (battery) values for `BATLEVELLOW`, `BATLEVELCRIT` and `BATACTIONCRIT`, then run `powercfg /setactive SCHEME_CURRENT` and query again to verify restoration. If a value was not available or you are unsure how to restore it, stop and ask for help rather than guessing. Do not perform a forced battery-drain test; verify the configuration from the query output only. Keep the original proof private and redact device/account details before any public upload.

#### 4. Calculate a suitable UPS size

Create **`ups_sizing.txt`** for Dr. Patel's reception. Read the wattage labels for:

- Your laptop charger or desktop PC.
- One monitor.
- One Wi-Fi router.

Use only equipment labels or official manufacturer specifications for the exact models. Record the source and units for each value. Do not open any device.

Calculate:

1. **Total load (W)** = PC/laptop power value + monitor power value + router power value.
2. **Base VA estimate** = total watts ÷ 0.6.
3. **VA with 25% headroom** = base VA estimate × 1.25.
4. Select the next available size from **600, 850, 1000 or 1500 VA** that is equal to or greater than the headroom-adjusted estimate.

Show each input, formula and calculation in the text file. If a label gives amps or volts rather than watts, do not multiply mains input volts by output amps blindly; use the device's rated input power in watts or a reliable manufacturer specification. The 0.6 power factor is the exercise's sizing assumption, not a universal value for every UPS. Also check the UPS's watt rating: a VA rating alone does not guarantee it can support the calculated watt load.

### Submission checklist

Submit these four deliverables:

- [ ] `laptop_power_profile.txt`
- [ ] `psu_connector_map.pdf`
- [ ] `ups_policy_proof.txt`
- [ ] `ups_sizing.txt`

### Safety and evidence rules

- Read equipment labels only; never open a PSU or UPS enclosure.
- Never work inside a powered desktop. Mains cord must be removed before an authorised case inspection.
- Do not force connectors, disconnect live equipment or probe electrical contacts.
- Record actual battery and charger values; never invent missing readings.
- Record original Windows battery power-plan values before changing them and restore them after capturing proof.
- Do not deliberately drain the battery to test shutdown behaviour.
- This is an assignment, not evidence that the practical work has been completed.

---

## Day 3: Peripheral Troubleshooting

**Theory:** 30 minutes  
**Practical:** 30 minutes  
**Scenario:** Sai Coaching Classes, Vadodara (fictional)

### Learning objectives

Recognise common peripheral faults and follow a safe, evidence-based troubleshooting process. Practise diagnosing a Windows print spooler problem, managing a print queue and checking whether a webcam is detected and working.

### Practical assignments

Use your own Windows 11 PC or laptop and only devices you are authorised to troubleshoot. These exercises deliberately change service/device state. Save actual command output and observations; do not invent successful results. Complete the tasks in order and restore normal operation at the end.

#### 1. Reproduce and resolve a printer-not-printing fault

Create **`spooler_fault_log.txt`** for the fictional Sai Coaching Classes. This exercise deliberately stops the Windows Print Spooler service, so do it only on your own PC when no one else is relying on its printing service.

1. Open **PowerShell as Administrator**.
2. Record the initial service status:

```powershell
Get-Service Spooler
```

3. Stop the Print Spooler:

```powershell
Stop-Service Spooler
Get-Service Spooler
```

4. Create a small plain-text Notepad document named **`fee_receipt_001.txt`**. Attempt to print it using **Microsoft Print to PDF**. Record what happened. With the spooler stopped, Windows will normally be unable to process the print job; record the actual message or behaviour rather than assuming a particular error.
5. Start the service again and verify its status:

```powershell
Start-Service Spooler
Get-Service Spooler
```

6. Retry printing the same Notepad file to **Microsoft Print to PDF**. Complete the PDF save prompt if shown, and verify that the PDF was created and opens.
7. Put the commands, the output of `Get-Service Spooler` before/during/after the fault, the observed failed attempt and the successful retry into **`spooler_fault_log.txt`**. Include the date and note whether the spooler returned to the **Running** state.

**Linux equivalent (study hint only):** On a Linux system using CUPS, the corresponding service commands are:

```bash
sudo systemctl stop cups
systemctl status cups
sudo systemctl start cups
systemctl status cups
```

Do not run Windows PowerShell commands on Linux or assume every distribution uses the same service name.

#### 2. Pause, inspect and clear a print queue

Create **`print_queue_log.txt`**. The goal is to observe three queued jobs and remove them without restarting the spooler or the PC.

1. Open **Settings > Bluetooth & devices > Printers & scanners > Microsoft Print to PDF > Open print queue** (wording may vary).
2. In the queue window, use the **Printer** menu and select **Pause Printing**. Confirm that the queue indicates it is paused.
3. Create three separate small Notepad files named **`fee_receipt_002.txt`**, **`fee_receipt_003.txt`** and **`fee_receipt_004.txt`**. Submit each to Microsoft Print to PDF while the queue is paused. If a PDF save prompt appears, record what happened; do not claim a job is queued unless it is actually visible in the queue.
4. In PowerShell, inspect the jobs:

```powershell
Get-PrintJob -PrinterName "Microsoft Print to PDF"
```

Record the actual job IDs, document names and statuses in **`print_queue_log.txt`**. If three jobs do not remain queued, record the limitation. Microsoft Print to PDF is a virtual printer and may process or prompt for output differently from a physical printer; if it will not hold jobs while paused, do not fabricate three queued jobs. You may ask a supervisor to demonstrate the queue exercise on an authorised physical printer, documenting the printer used and the difference from the assigned virtual printer.

5. Remove only the jobs created for this exercise. Use the actual IDs returned by `Get-PrintJob`; do not assume an ID is always `1`. For example:

```powershell
Remove-PrintJob -PrinterName "Microsoft Print to PDF" -ID 1
```

Replace `1` with each actual job ID that you have verified belongs to this exercise. Re-run `Get-PrintJob` and record the result.
6. In the queue window, clear **Pause Printing** (resume the queue). Check the queue again and record whether it is empty.

**Important constraint:** Do not restart the Print Spooler service or restart the PC during this task. Do not delete jobs belonging to another user or unrelated work. If the queue contains unrelated jobs, stop and ask before changing them.

#### 3. Diagnose and restore a webcam

Create **`camera_fault_log.txt`**, **`camera_error.png`** and **`camera_fixed.jpg`**. Only disable the webcam. Never disable the keyboard, mouse, touchpad or any other device.

1. Before changing anything, open **PowerShell as Administrator** and record the camera devices:

```powershell
Get-PnpDevice -Class Camera
```

Save the output in **`camera_fault_log.txt`** under a heading such as **Before disabling**. Identify the exact webcam by its friendly name. If more than one camera is listed, make sure you can distinguish the webcam you intend to test.
2. Open **Device Manager** with administrator permission. Expand **Cameras** (or the category in which the webcam appears), right-click only the identified webcam and choose **Disable device**. Confirm the prompt only after checking the device name. Do not disable other devices.
3. Open the Windows **Camera** app and record the error or behaviour. Capture a screenshot and save it as **`camera_error.png`**. Do not include private information or other people's faces in the screenshot.
4. Return to Device Manager, right-click the same webcam and choose **Enable device**.
5. Run the device query again and record the output under **After enabling**:

```powershell
Get-PnpDevice -Class Camera
```

6. Open the Camera app and take a photo of a plain wall or another non-sensitive subject. Save it as **`camera_fixed.jpg`** and open it to confirm it is a valid image.
7. Run `Get-PnpDevice -Class Camera` once more and record the output under **After functional test** in **`camera_fault_log.txt`**. Note whether the webcam status returned to normal and whether the Camera app successfully captured the photo.

If the Camera app does not show an error while the webcam is disabled, record the actual behaviour and any error code shown; do not manufacture an error screenshot. If the webcam is not listed under the Camera class, stop and ask for help identifying the correct device category rather than disabling an uncertain device. Some laptops have a physical camera shutter or privacy key; check it if the camera does not work after re-enabling.

### Submission checklist

- [ ] `spooler_fault_log.txt` — service status and printer test before/during/after the fault.
- [ ] `print_queue_log.txt` — pause, job inspection, removal and final queue status.
- [ ] `camera_fault_log.txt` — webcam query output before, during and after the test.
- [ ] `camera_error.png` — genuine screenshot of the observed Camera app behaviour while the webcam is disabled.
- [ ] `camera_fixed.jpg` — genuine photo captured after the webcam is enabled.

### Safety and evidence rules

- Stop the Print Spooler only on your own PC when no other user depends on it, and start it again immediately after the fault test.
- Do not restart the spooler or PC during the print-queue exercise.
- Remove only the print jobs you created; never delete another person's jobs.
- Disable only the identified webcam. Never disable keyboard, mouse, touchpad or unrelated devices.
- Restore the webcam to **Enabled** and verify that it works before finishing.
- Redact usernames, document contents, serial numbers and unique hardware identifiers before publishing logs or screenshots publicly.
- If a virtual printer does not behave as the exercise expects, record the limitation honestly; do not claim an unobserved result.
- This section describes the assignment only. It does not mean the practical work has been completed.

---

## Day 4: Connecting and Testing Peripherals

**Practical:** 1 hour  
**Scenario:** Hotel Saurashtra Residency, Rajkot (fictional)

### Learning objectives

Practise adding and testing a Windows printer, diagnosing a webcam permission problem, and investigating USB peripheral power-management settings. Verify each change with command output and a real functional test.

### Practical assignments

Use your own Windows 11 PC or laptop. Run administrator commands only when required, and record actual output. Do not install third-party drivers or claim a test succeeded unless you verified it.

#### 1. Add and test a front-desk PDF printer

Create a printer named **`FRONTDESK_BILLS`** for the fictional hotel using the built-in Microsoft Print to PDF driver. Open **PowerShell as Administrator** and run:

```powershell
Add-Printer -Name "FRONTDESK_BILLS" -DriverName "Microsoft Print To PDF" -PortName "PORTPROMPT:"
```

If Windows reports that the driver name or port is unavailable, inspect the locally installed printer drivers and ports with `Get-PrinterDriver` and `Get-PrinterPort`. Use the exact built-in driver/port names present on your PC; do not download a driver. Do not create a duplicate if the printer already exists—inspect it first.

1. Open **Settings > Bluetooth & devices > Printers & scanners** and turn off **Let Windows manage my default printer** (wording may vary).
2. Set **FRONTDESK_BILLS** as the default printer. You can use the classic PrintUI command:

```powershell
rundll32 printui.dll,PrintUIEntry /y /n "FRONTDESK_BILLS"
```

3. Verify the default printer:

```powershell
Get-CimInstance Win32_Printer | Where-Object Default | Select-Object Name
```

4. Create a three-line fictional guest bill in Notepad for **Room 204**. Do not use real guest information. Print it to **FRONTDESK_BILLS** and save the PDF as **`guest_bill_204.pdf`**.
5. Open the PDF and confirm the text and room number are readable. Record the driver, port, printer status, default-printer result and print-test outcome in **`frontdesk_proof.txt`** (the final combined proof is completed in Task 4).

**Constraint:** Use only the driver already installed with Windows. Do not download or install any driver from the internet.

#### 2. Diagnose a webcam permission fault

Create **`camera_blocked.png`** and **`camera_ok.jpg`** for the fictional hotel front desk.

1. Open **Settings > Privacy & security > Camera**.
2. Note the original Camera access and app-access settings before changing them. Turn **Camera access** off (Windows may show slightly different wording).
3. Open the Windows **Camera** app and observe the result. Capture the actual failure or blocked-access message as **`camera_blocked.png`**. Do not manufacture an error screenshot if the app behaves differently.
4. Return to the Camera privacy settings and turn Camera access back on. Also confirm that **Let apps access your camera** and the Camera app's own permission are enabled where those controls are available.
5. Reopen the Camera app, take a photo of a plain wall or another non-sensitive subject, and save it as **`camera_ok.jpg`**. Open the image to confirm it is valid.
6. Record the original setting, the blocked test, the restored settings and the successful/unsuccessful photo test in your session notes.

**Windows 10 note:** The setting is generally labelled **Allow apps to access your camera**. Menu names vary by Windows version.

**Privacy:** Do not include faces, private notifications or personal information in the screenshot/photo. Restore the original privacy configuration if it was more restrictive than the working setting, and document any limitation.

#### 3. Test USB selective suspend on AC power only

This exercise changes the USB selective-suspend setting for the active power plan while the PC is connected to AC power. **Do not change the battery (DC) setting.**

1. Before changing anything, record the current USB settings:

```powershell
powercfg /query SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226
```

2. In the output, identify the **Current AC Power Setting Index** and **Current DC Power Setting Index**. Save the original values in your private notes so you can restore the AC setting later. Do not proceed if you cannot identify the AC/DC values.
3. Disable USB selective suspend for AC power only:

```powershell
powercfg /setacvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 0
powercfg /setactive SCHEME_CURRENT
```

4. Save the query output as **`usb_suspend_proof.txt`**:

```powershell
powercfg /query SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3
```

5. Confirm that the USB selective-suspend **AC** index is `0x00000000`. Check that the **DC** index still matches the original value. Record both values in your proof file.
6. With the PC on AC power, test the peripheral that was disconnecting (for example, a webcam or USB mouse) and record whether the issue changes. A single successful test does not prove the setting is the only cause.

**Restore after testing:** To avoid leaving a power-management change in place unnecessarily, restore the original AC index you recorded in Step 2 using the same `powercfg /setacvalueindex` command with that original value, then run `powercfg /setactive SCHEME_CURRENT` and query again to verify restoration. Keep the proof showing the test value of zero and add a separate note with the restored value. Leave the DC setting untouched throughout.

#### 4. Capture final front-desk proof and remove the temporary printer

Before removing the temporary printer, run these commands in PowerShell and save all output in **`frontdesk_proof.txt`**:

```powershell
Get-Printer -Name FRONTDESK_BILLS | Format-List Name,DriverName,PortName,PrinterStatus

Get-CimInstance Win32_Printer | Where-Object Default | Select-Object Name

Get-PnpDevice -Class Camera -PresentOnly
```

The default-printer query must show **FRONTDESK_BILLS** at this point. If it does not, resolve the default-printer selection and capture the correct output before continuing. The camera query should reflect the actual device status; it does not by itself prove that the Camera app can capture an image.

After saving and checking the proof, remove only the temporary printer created for this exercise:

```powershell
Remove-Printer -Name "FRONTDESK_BILLS"
```

Verify that the temporary printer is gone:

```powershell
Get-Printer -Name "FRONTDESK_BILLS" -ErrorAction SilentlyContinue
```

If you had a different default printer before the exercise, verify that Windows has returned to an appropriate default and set it back if necessary. Do not remove any other printer.

### Submission checklist

- [ ] `guest_bill_204.pdf` — three-line fictional Room 204 bill printed through the temporary PDF printer.
- [ ] `camera_blocked.png` — genuine screenshot of the permission-blocked Camera app behaviour.
- [ ] `camera_ok.jpg` — genuine photo captured after camera access was restored.
- [ ] `usb_suspend_proof.txt` — query showing AC index zero, unchanged DC index, test observation and restored AC value.
- [ ] `frontdesk_proof.txt` — printer details, default-printer output showing FRONTDESK_BILLS, camera device output and removal verification.

### Safety and evidence rules

- Do not download drivers or install software from the internet for this task.
- Record the original default printer and restore it after the temporary printer is removed.
- Save the default-printer proof before removing **FRONTDESK_BILLS**.
- Change USB selective suspend on AC power only; do not alter the DC/battery value.
- Record the original AC setting and restore it after the test.
- Restore camera access to its original privacy state after testing; document any setting that must remain enabled for the functional test.
- Use fictional guest information only and redact private details from public evidence.
- This section documents the assignment only. It does not mean the practical work has been completed.

---

## Interview questions and model answers

### 1. What is a peripheral device? Give two examples commonly used with a desktop computer.

A peripheral is a device connected to a computer to provide input, output, storage or additional functionality. Common examples include a keyboard (input device) and a printer (output device). Other examples are a mouse, webcam, scanner, external drive, speakers and monitor. Some peripherals connect internally, while many are external USB or network devices.

### 2. What is the primary function of a printer, and what are the two most common types found in offices?

A printer produces a physical copy of digital information, such as documents, labels or images. Two common types are:

- **Inkjet printer:** Sprays tiny droplets of liquid ink onto paper. It is often used for colour documents and photos.
- **Laser printer:** Uses an electrostatic process, toner powder and heat to fuse text or images onto paper. It is commonly used for high-volume office printing.

The best choice depends on print volume, colour needs, speed and running cost.

### 3. How does a scanner differ from a webcam in terms of function?

A scanner captures a still, detailed image of a physical document, photograph or object and converts it into a digital file. A webcam captures live or moving video, and can also take still pictures. Scanners are designed for document capture and often provide higher optical resolution; webcams are designed for real-time communication and video.

### 4. Name two common connection interfaces used to connect printers to computers.

- **USB:** A direct wired connection between the printer and computer.
- **Network connection:** Ethernet or Wi-Fi allows multiple computers and devices to access a network printer.

Some printers also support Bluetooth or legacy interfaces, depending on the model.

### 5. What is an SMPS, and what is its role inside a computer system?

An SMPS (Switched-Mode Power Supply) converts incoming AC mains electricity into regulated DC voltages required by computer components. It supplies power to the motherboard, CPU, GPU, drives, fans and other devices through the appropriate connectors. A good-quality PSU also provides protection features such as over-current, over-voltage, short-circuit and over-temperature protection, depending on its design.

### 6. Explain the difference between an SMPS and a UPS.

An **SMPS/PSU** is the computer's internal power supply. It converts mains AC power into the DC voltages used by computer components.

A **UPS (Uninterruptible Power Supply)** is an external battery-backed device placed between the mains supply and equipment. It can provide temporary power during an outage and may also provide surge protection and voltage regulation, depending on the model. A UPS does not replace the PSU; the two perform different jobs.

### 7. How would you identify the main power connector for the motherboard?

The main motherboard power connector is normally the large **24-pin ATX connector** (some older systems use 20-pin or 20+4-pin designs). It is wider than most other PSU connectors and connects to the matching socket on the motherboard, commonly near its edge. Check the motherboard and PSU manuals and match the connector labels and shape. Never force a connector or use a modular PSU cable from a different PSU model unless the manufacturer confirms compatibility; PSU-side modular pinouts are not universally standardised.

### 8. What could happen if you connect a peripheral using the wrong power cable or connector?

The device may fail to operate, receive incorrect voltage or polarity, overheat, or suffer permanent electrical damage. In severe cases, incorrect cabling can damage the PSU, motherboard or connected equipment and create a safety hazard. Check the device's voltage, current, polarity and connector requirements against its official label/manual. Do not force connectors or assume that a plug that physically fits is electrically compatible.

### 9. A user reports that their printer is not printing. What are the first three things you would check?

1. **Power and status:** Confirm the printer is switched on and has no error light or display message.
2. **Connection:** Check the USB cable or network/Wi-Fi connection, and confirm the computer and printer are on the correct network if network printing is used.
3. **Paper, ink/toner and queue:** Check for paper jams, loaded paper and adequate ink/toner. On the computer, check whether the correct printer is selected and whether jobs are stuck in the print queue.

Then print a printer self-test/status page if the model supports it to help separate printer hardware problems from computer or driver problems.

### 10. Describe a common webcam issue and how you would troubleshoot it.

A common issue is that the webcam is not detected or another application cannot access it. I would:

1. Check the USB connection, try another known-working port and avoid an unpowered hub during testing.
2. Check whether the camera has a privacy shutter or hardware disable switch.
3. Confirm that the operating system detects the camera and that the correct driver is installed.
4. Check camera privacy permissions and ensure another application is not exclusively using it.
5. Test with the operating system's camera application or a known-compatible video application.
6. Consult the manufacturer's support page if the device remains undetected.

### 11. A scanner is not detected after connecting it. Give two possible reasons.

1. **Hardware or connection issue:** A loose/damaged USB cable, faulty port, insufficient power, disconnected power adapter or network connectivity problem.
2. **Software or compatibility issue:** Missing or incorrect driver, unsupported operating system, disabled device, or missing application/privacy permissions.

Test the cable and port with another device, check the scanner's power/status, then inspect the operating system's device list and install the correct driver/software from the manufacturer.

### 12. If a printer shows “offline” in Windows, what steps would you take?

1. Confirm the printer is powered on and has no paper, toner or hardware error.
2. Check the USB/network connection and confirm network printers are reachable on the correct network.
3. In **Settings > Bluetooth & devices > Printers & scanners**, select the printer and open its queue.
4. Check that Windows has not enabled **Use Printer Offline** or **Pause Printing** in the queue menu.
5. Clear stuck jobs if appropriate, then restart the printer and the computer's print service if needed.
6. Confirm the correct printer/port is selected and update or reinstall the manufacturer's driver if the issue continues.

Menu names vary slightly by Windows version. Avoid deleting jobs if the user needs them without first confirming.

### 13. Briefly describe setting up a new USB printer on a Windows PC.

1. Check the printer's supported Windows versions and download the correct driver/software from the manufacturer's official site if Windows does not provide a suitable driver.
2. Power on the printer and load paper/ink or toner as instructed.
3. Connect the printer directly to a USB port when the installer requests it, or follow the manufacturer's installation sequence.
4. Allow Windows to detect and configure the device; complete any driver installation prompts.
5. Open **Settings > Bluetooth & devices > Printers & scanners** and confirm the printer appears.
6. Set it as the default printer if required and print a test page.
7. Confirm the output quality and check for any remaining device errors.

### 14. How would you connect and test a webcam on Linux?

Connect the webcam to a USB port and check detection with commands such as:

- `lsusb` — lists USB devices.
- `dmesg` — displays recent kernel messages; use appropriate permissions if required.
- `ls -l /dev/video*` — checks for video device nodes.
- `v4l2-ctl --list-devices` — lists Video4Linux devices if the `v4l-utils` package is installed.

Then test the camera with a compatible application such as Cheese or another Video4Linux application. Check user permissions, application access and distribution-specific driver support if it does not work. Do not assume every webcam requires a separate proprietary driver; many use standard kernel drivers.

### 15. A USB keyboard is not working after plugging it into a new port. What would you check?

First check that the plug is fully inserted and try a known-working USB port, preferably directly on the computer rather than through a hub. Test the keyboard on another computer and test another keyboard in the original port to isolate the fault. In Windows, inspect **Device Manager** for USB or keyboard errors, then try scanning for hardware changes and installing relevant chipset/USB updates from the computer manufacturer. Also check BIOS/UEFI keyboard support if it fails before Windows starts.

### 16. A printer and laptop are provided, but the printer is not detected. How would you resolve it?

1. Identify the printer model and whether it uses USB, Ethernet or Wi-Fi.
2. Check printer power, display/error status, cables and network connection.
3. For USB, try a known-working cable and direct laptop port. For network printing, confirm both devices are on the intended network and check the printer's network status.
4. Check the operating system version and install the correct driver or supported printing software from the manufacturer.
5. Add the printer through the OS printer settings and select the correct device/port.
6. Print a test page and verify normal operation.
7. If it remains undetected, test the printer with another computer or network to isolate the fault.

### 17. What macOS settings might you need to adjust when installing a new scanner?

Open **System Settings > Printers & Scanners** (the exact label can vary by macOS version) and add the scanner or multifunction printer. Confirm that macOS recognises the device and install manufacturer software only if required and supported. Check app permissions under **Privacy & Security**, particularly permissions relevant to the scanning application and file access. Test scanning using Image Capture or the manufacturer's supported app. For network scanners, confirm network connectivity and that the device supports the macOS version.

### 18. How can you verify whether a newly connected peripheral is recognised in Windows?

Open **Device Manager** and look under the relevant category, such as Cameras, Keyboards, Printers, Universal Serial Bus controllers or Imaging devices. Check for warning symbols or an unknown device. You can also open **Settings > Bluetooth & devices** or the relevant device settings page. For a printer or camera, test it with the appropriate Windows application. Recognition in Device Manager does not always prove every feature works, so perform a functional test too.

### 19. Name a Linux command or tool to check whether a USB device is detected.

Use `lsusb` to list USB devices and identify the connected device by vendor/product information. Other useful tools include `dmesg` to inspect recent kernel detection messages and `journalctl -k` to review kernel logs. For a webcam, check `/dev/video*` and, if installed, use `v4l2-ctl --list-devices`.

### 20. When installing a printer on Linux, what is CUPS and why is it important?

CUPS stands for **Common UNIX Printing System**. It is a printing system used by many Unix-like operating systems, including many Linux distributions. It manages printers, print queues and print jobs, and communicates with printers using supported drivers or printer descriptions and protocols. Administrators can manage printers through desktop settings, command-line tools or the CUPS web interface when enabled. The exact setup depends on the Linux distribution and printer support.

### 21. Explain how to safely remove a USB-connected peripheral from a Windows PC.

For storage devices, close all files and applications using the drive, then use the **Safely Remove Hardware and Eject Media** option in the system tray and wait for confirmation before unplugging. This helps prevent data loss from pending writes. For non-storage devices such as a keyboard or mouse, safe-eject is usually not required, but close any active operation and disconnect carefully. Never pull a cable by the wire; hold the connector.

### 22. If a UPS beeps and the computer shuts down during a power cut, what could be the issue?

Possible causes include an aged or failed UPS battery, a load that exceeds the UPS's rated capacity, or a battery that was not fully charged. The UPS may be warning that it has switched to battery and has little runtime remaining. Check the UPS display/software and alarm pattern, its load rating in watts and VA, battery age and self-test results. Replace the battery only with a manufacturer-approved type or have the unit serviced. Do not open a UPS unless qualified; internal components can retain dangerous voltages.

### 23. Describe how adjusting OS power settings could resolve a peripheral connectivity issue.

A computer may suspend a USB device to save power, and the device or driver may fail to resume correctly. On Windows, testing USB selective suspend or relevant power-management options may help diagnose repeated disconnects. In Device Manager, some USB hubs expose a power-management option allowing the computer to turn off the device to save power. Change settings carefully, test one change at a time, and restore defaults if there is no improvement. Also check chipset and device-driver updates. Disabling power saving globally can increase energy use and is not always the best permanent fix.

### 24. How would you use ChatGPT to troubleshoot a non-working scanner, and verify its suggestions?

I would provide the scanner model, operating system/version, connection type, exact error message and troubleshooting already attempted. I would ask for a safe step-by-step checklist, starting with power, cable/network connection, OS detection, driver and application checks. I would test one change at a time and record the result. I would verify model-specific instructions against the scanner manufacturer's manual and official support page, and confirm that any driver is from a trusted official source. AI suggestions can be inaccurate or outdated, so I would not treat them as authoritative.

### 25. A user wants one printer to work with Windows and macOS. What compatibility factors should you check?

Check that the printer model supports the relevant Windows and macOS versions and that official drivers or supported built-in printing protocols are available. Confirm the connection options (USB, Ethernet or Wi-Fi), network security requirements, and whether both computers can access the printer. Consider supported print languages/protocols, scanning software compatibility for multifunction devices, and vendor support lifecycle. A printer that supports standard network printing may work on both systems without identical vendor software, but confirm the exact model's specifications.

### 26. A webcam works on Windows but not Linux. What troubleshooting steps would you take?

1. Identify the exact webcam model and check Linux compatibility and known support information.
2. Connect it directly and run `lsusb` to see whether the USB device is detected.
3. Review `dmesg` or `journalctl -k` for driver or USB errors.
4. Check whether a video device such as `/dev/video0` exists and inspect it with `v4l2-ctl --list-devices` if available.
5. Check that the application has camera permission and the user has the required device access.
6. Update the distribution and supported kernel/firmware packages, and test with another compatible camera application.
7. Consult the distribution and manufacturer's documentation before installing third-party drivers.

A device working on Windows does not guarantee the manufacturer provides a Linux driver; Linux may instead use a standard class driver.

### 27. Explain the process of installing an OS and ensuring connected peripherals work afterwards.

First check the computer's hardware requirements and confirm that peripherals are supported by the intended OS version. Back up important data and prepare trusted installation media. Install the OS using the manufacturer's or distribution's documented process. After installation, apply OS updates and install appropriate chipset, graphics, network and peripheral drivers from official sources. Connect devices and verify detection in the OS settings or device manager. Configure printers, scanners, cameras, audio devices and other peripherals, then run a functional test for each. Record any unsupported devices and investigate model-specific alternatives.

### 28. How can an AI assistant help identify unknown power connectors, and why confirm before use?

An AI assistant can help interpret a clear photograph or description and suggest a connector type, such as ATX motherboard power, CPU EPS, PCIe GPU power or SATA power. However, similar-looking connectors can have different pinouts and electrical purposes. Image recognition may misread the connector, cable label or orientation. Confirm the cable's exact part number and pinout using the PSU and device manufacturers' official documentation before connecting it. Never rely only on physical fit or an AI guess, particularly with modular PSU cables.

### 29. Compare adding a printer in Windows versus Linux.

**Windows:** Users commonly add printers through Settings or Control Panel. Windows may detect the printer automatically, use a built-in driver, or prompt for a manufacturer driver. Device Manager and the print queue help with troubleshooting.

**Linux:** Users commonly add printers through the desktop's printer settings, CUPS tools or distribution-specific utilities. CUPS manages queues and printing, while support may use driverless IPP printing, vendor packages or supported printer drivers. The exact process varies by distribution and printer model.

In both systems, confirm connectivity, install only trusted supported software, select the correct printer and print a test page.

### 30. Describe how to connect and test a USB webcam on Windows and macOS. What differences might you encounter?

**Windows:** Connect the webcam, allow device detection, check it in Device Manager under Cameras, review camera privacy permissions in Settings, then test it with the Camera app or a video application.

**macOS:** Connect the webcam, open a supported camera application such as FaceTime or Photo Booth, and grant camera access under **System Settings > Privacy & Security > Camera** when prompted. Check manufacturer software only if needed and supported.

Both systems may detect standard USB webcams automatically. Differences can include driver availability, privacy settings, application permissions and vendor utility support. If the camera fails, test another port/cable and check the manufacturer's OS compatibility information.

### 31. A user has frequent power surges and peripherals keep restarting. How would you advise them?

Recommend having the electrical supply checked by a qualified electrician if surges or outages are frequent. Use a reputable surge protector with an appropriate rating, or a properly sized UPS for equipment that needs temporary backup power. A UPS with suitable surge protection can help maintain power during short outages, but it must be sized for the total load and required runtime. Connect equipment according to the UPS manufacturer's instructions and do not overload it. Replace damaged or unreliable power strips and avoid daisy-chaining surge protectors.

### 32. What is the impact of using an underpowered SMPS in a system with many peripherals?

An underpowered or poor-quality PSU may be unable to provide stable power when the CPU, GPU, drives, fans and USB-powered devices draw current simultaneously. Symptoms can include random shutdowns, restarts, instability, failed startup or devices disconnecting under load. Inadequate or poor-quality power delivery can also stress components. Calculate system requirements using realistic peak loads, allow suitable headroom and choose a reputable PSU with the correct connectors and protections. Do not assume a higher wattage label alone guarantees quality.

### 33. Why are device drivers important for peripherals across different operating systems?

A device driver is software that allows an operating system to communicate with and control a hardware device. It translates OS requests into operations the hardware understands and exposes supported features to applications. Different operating systems use different driver models and interfaces, so a driver for Windows may not work on Linux or macOS. The OS may include a built-in class driver, or the manufacturer may provide a separate supported driver. Use drivers from trusted official sources and check OS/version compatibility.

### 34. How could a faulty power supply cause peripheral issues, and how would you distinguish a peripheral fault from a PSU fault?

A failing PSU or unstable power delivery can cause multiple devices to disconnect, reset or behave unpredictably, especially when system load increases. To investigate, check whether several unrelated devices are affected at the same time and whether the issue occurs under load. Inspect power connections and review system logs for relevant errors. Test the peripheral on another known-good compatible computer or power source, and test the computer with known-good compatible peripherals. A qualified technician can test the PSU with appropriate equipment or substitute a known-good, correctly rated PSU. Do not open the PSU; it can contain hazardous voltages even when unplugged.

### 35. A printer works on Windows but not Linux, and its power supply is confirmed working. What would you investigate next?

Focus on Linux support and configuration:

1. Confirm the exact printer model and check Linux/distribution compatibility.
2. Check whether the printer is detected over USB or network.
3. Review CUPS service status and the printer queue.
4. Check whether driverless IPP printing is supported or whether a vendor driver/package is required.
5. Verify the correct connection URI, network address, permissions and firewall/network settings.
6. Review system and CUPS logs for errors.
7. Install supported software only from trusted distribution repositories or the printer manufacturer's official site, then print a test page.

Working on Windows proves the printer can function, but does not guarantee the same driver or protocol is configured on Linux.

### 36. During a new OS installation, some peripherals are not detected. What steps would you take?

1. Identify each missing device by model and connection type.
2. Check physical power, cables, ports, hubs and network connectivity.
3. Confirm the device is supported by the installed OS version and hardware architecture.
4. Install OS updates and the correct chipset, USB, network and device drivers from official sources.
5. Check Device Manager on Windows or relevant device listings and kernel logs on Linux; use System Information and device settings on macOS.
6. Check BIOS/UEFI settings if a built-in controller or port is disabled.
7. Test devices individually, using known-good cables/ports and another computer where possible.
8. Configure application permissions and device settings, then perform a functional test.
9. Document devices that remain unsupported and consult the manufacturer or OS vendor for supported alternatives.

---

## Practical knowledge checks

Practise these tasks on your own computer or in a safe lab:

- Identify USB, Ethernet, Wi-Fi and common display/peripheral connections.
- Locate the PSU's 24-pin ATX, CPU EPS, PCIe GPU and SATA power connectors using a labelled diagram and the PSU manual.
- In Windows, inspect a connected device in Device Manager and add a test printer if one is available.
- On Linux, practise `lsusb`, `dmesg` and checking `/dev/video*` for a webcam.
- On macOS, locate Printers & Scanners and camera/privacy permissions.
- Explain the difference between a PSU, UPS and surge protector.
- Write a safe troubleshooting sequence for a printer, scanner and webcam that is not detected.

## Safety and accuracy notes

- Never force a power connector. Confirm voltage, current, polarity and pinout using official documentation.
- Modular PSU cables are not universally interchangeable, even when they appear to fit.
- Do not open a PSU or UPS; hazardous voltages may remain inside.
- Disconnect mains power before working inside a desktop computer.
- Use trusted official sources for drivers and firmware.
- AI tools can assist with troubleshooting but must not replace manufacturer documentation or safe testing.
- This guide records study material only. It does not claim that the learner has completed the module, performed every practical task, passed a CompTIA exam or earned a certification.
