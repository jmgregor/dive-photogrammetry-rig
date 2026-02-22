# System Architecture Document (SAD)

<!--
📚 LEARNING NOTES - WHAT IS A SYSTEM ARCHITECTURE DOCUMENT?

A SAD (System Architecture Document) answers: "HOW will we build this system?"

It's the bridge between:
- Requirements (WHAT we need) ← from 01_Requirements.md
- Detailed Design (specific implementations) ← goes into subsystem docs

Industry perspective:
- Written by Systems Architects (your Architect hat)
- Reviewed by all engineering disciplines (your multi-hat advantage!)
- Used to guide detailed design work

Key principle: Architecture defines:
- STRUCTURE: How components are organized
- BEHAVIOR: How components interact
- DECISIONS: Why you chose this approach over alternatives

The architecture is NOT:
- A detailed spec (that's in subsystem docs)
- Implementation code (that's in /firmware and /software)
- A requirements list (that's in 01_Requirements.md)

Think of it as the "blueprint" while requirements are the "specification."
-->

**Document Status:** [Not Started / Draft / In Review / Approved]  
**Version:** 0.1  
**Last Updated:** 2026-02-12  
**Owner:** [Your Name] - Systems Architect  
**Phase:** 0 - Project Definition

---

## Document Purpose

<!--
💡 TIP: Start every technical doc with a clear purpose statement.
Prevents scope creep and helps readers understand what to expect.
-->

This document defines the high-level architecture for the Underwater Photogrammetry Rig, including:
- System decomposition (subsystems and interfaces)
- Architectural decisions and rationale (ADRs)
- Technology selections with trade-off analysis
- Interface control documents (ICDs)
- Theory of operation

**Prerequisites:** Read `01_Requirements.md` first - architecture implements those requirements.

**Related Documents:**
- `03_Camera_Architecture.md` - Detailed camera subsystem design
- `04_Electrical_Design.md` - Detailed electrical subsystem design
- `05_Mechanical_Design.md` - Detailed mechanical subsystem design
- `06_Firmware_Architecture.md` - Detailed firmware design
- `07_Software_Pipeline.md` - Detailed software design

---

## 1. System Overview

<!--
📚 LEARNING: Start with the "30,000 foot view" before diving into details.

Industry practice: Show context first (what the system IS) before decomposition (what it's MADE OF).
-->

### 1.1 System Description

[Write 2-3 sentences describing the complete system from a user perspective]

<!--
Example template:
"The Underwater Photogrammetry Rig is a dual-camera stereo imaging system designed for 
underwater 3D reconstruction. It consists of two synchronized cameras in a waterproof 
housing with manual trigger control, powered by internal batteries, and post-processed 
on a PC to generate 3D models."

Keep it simple - imagine explaining to a non-technical stakeholder.
-->

### 1.2 System Context Diagram

<!--
📚 LEARNING: Context diagrams show the system boundary.

What's INSIDE the system (what you're building)?
What's OUTSIDE the system (external interfaces)?

Industry tip: Use simple boxes and arrows - clarity over complexity.
-->

```
┌─────────────────────────────────────────────────────────────┐
│                    EXTERNAL ENVIRONMENT                     │
│                                                             │
│  ┌──────────┐         ┌──────────────┐      ┌───────────┐ │
│  │  Diver   │────────▶│  Photogram.  │─────▶│ 3D Model  │ │
│  │ (Human)  │         │     Rig      │      │  Output   │ │
│  └──────────┘         └──────────────┘      └───────────┘ │
│       │                      │                             │
│       │                      │                             │
│  ┌────▼──────┐          ┌───▼────────┐                    │
│  │ Underwater│          │ Processing │                    │
│  │Environment│          │     PC     │                    │
│  └───────────┘          └────────────┘                    │
└─────────────────────────────────────────────────────────────┘

Inputs:
- Manual trigger (diver button press)
- Ambient light (underwater environment)
- Power (batteries)

Outputs:
- Synchronized stereo images (SD cards)
- Status feedback (LEDs)

External Systems:
- Processing PC (Metashape/Meshroom software)
- 3D model viewers (web browsers, CAD tools)
```

<!--
💡 ACTION: Customize this diagram for your specific interfaces.
Tools you can use: draw.io, Mermaid, PowerPoint, or just ASCII art.
-->

---

## 2. System Decomposition

<!--
📚 LEARNING: Decomposition breaks the system into manageable subsystems.

Good decomposition follows these principles:
- HIGH COHESION: Things that change together, live together
- LOW COUPLING: Minimize dependencies between subsystems
- SINGLE RESPONSIBILITY: Each subsystem has one clear job

Think of it like organizing a company: departments (subsystems) have clear roles
and communicate through defined channels (interfaces).
-->

### 2.1 Subsystem Block Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                  PHOTOGRAMMETRY RIG SYSTEM                      │
│                                                                 │
│  ┌──────────────────┐              ┌──────────────────┐        │
│  │   Camera Left    │              │   Camera Right   │        │
│  │                  │              │                  │        │
│  │ - Image Sensor   │              │ - Image Sensor   │        │
│  │ - Lens           │              │ - Lens           │        │
│  │ - SD Card        │              │ - SD Card        │        │
│  └────────┬─────────┘              └─────────┬────────┘        │
│           │                                  │                 │
│           │  Trigger Signal                  │                 │
│           │         ┌────────────────┐       │                 │
│           └────────▶│ Sync Controller│◀──────┘                 │
│                     │                │                         │
│                     │ - MCU/Logic    │                         │
│                     │ - Trigger Gen  │                         │
│                     │ - Status LEDs  │                         │
│                     └───────┬────────┘                         │
│                             │                                  │
│                    ┌────────▼────────┐                         │
│                    │ Power Subsystem │                         │
│                    │                 │                         │
│                    │ - Battery       │                         │
│                    │ - Regulation    │                         │
│                    │ - Distribution  │                         │
│                    └────────┬────────┘                         │
│                             │                                  │
│  ═══════════════════════════╪═══════════════════════════════  │
│         ALL ENCLOSED IN     │                                  │
│  ┌──────────────────────────▼──────────────────────────────┐  │
│  │              Mechanical Housing                         │  │
│  │                                                          │  │
│  │  - Waterproof Enclosure                                 │  │
│  │  - Optical Ports (Left/Right)                           │  │
│  │  - Trigger Button (External)                            │  │
│  │  - Status Window (LED visibility)                       │  │
│  │  - Camera Baseline Mechanism                            │  │
│  └──────────────────────────────────────────────────────────┘  │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘

POST-PROCESSING (External to Rig)
┌─────────────────────────────────────────────────────────────────┐
│                     SOFTWARE PIPELINE                           │
│                                                                 │
│  ┌────────┐   ┌────────────┐   ┌───────────┐   ┌──────────┐   │
│  │ Ingest │──▶│ Preprocess │──▶│Photogram. │──▶│ Export/  │   │
│  │ Module │   │  Module    │   │  Engine   │   │ Viz      │   │
│  └────────┘   └────────────┘   └───────────┘   └──────────┘   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

<!--
💡 TIP: This is YOUR system - customize this diagram!
As you make design decisions (Arduino vs ESP32, IR vs wired trigger, etc.),
update this diagram to reflect your choices.
-->

### 2.2 Subsystem Descriptions

<!--
📚 LEARNING: For each subsystem, answer:
- WHAT does it do? (responsibility)
- WHY does it exist? (requirements it satisfies)
- HOW does it connect? (interfaces to other subsystems)
- WHERE are details? (reference to detailed design doc)

Keep this section high-level - detailed specs go in subsystem docs.
-->

#### Subsystem 1: Camera Subsystem (Left & Right)

**Responsibility:**
- Capture high-resolution RAW images on trigger command
- Store images to removable media
- Provide image metadata (timestamp, exposure settings)

**Satisfies Requirements:**
- REQ-IMG-001 through REQ-IMG-005 (image capture requirements)

**Interfaces:**
- INPUT: Trigger signal from Sync Controller
- OUTPUT: Status/confirmation signal (if available from camera)
- OUTPUT: Image files on SD card

**Key Design Decisions:**
- [TBD after camera trade study]

**Detailed Design Reference:**
- See `03_Camera_Architecture.md` for complete camera subsystem design

---

#### Subsystem 2: Synchronization Controller

**Responsibility:**
- Detect user trigger input (button press)
- Generate synchronized trigger signals to both cameras
- Provide visual feedback (success/failure indication)
- Log sync events (if capability exists)

**Satisfies Requirements:**
- REQ-SYNC-001 through REQ-SYNC-004 (synchronization requirements)
- REQ-UI-001, REQ-UI-002 (user interface requirements)

**Interfaces:**
- INPUT: Trigger button (from mechanical housing)
- INPUT: Power from Power Subsystem
- OUTPUT: Camera trigger signals (to Left and Right cameras)
- OUTPUT: Status LEDs (visible through housing window)
- OUTPUT: [Optional] Sync confirmation from cameras

**Key Design Decisions:**
- [TBD: Microcontroller selection - Arduino, ESP32, discrete logic?]
- [TBD: Trigger protocol - IR, wired, or hybrid?]

**Detailed Design Reference:**
- See `04_Electrical_Design.md` for circuit design
- See `06_Firmware_Architecture.md` for control logic

---

#### Subsystem 3: Power Subsystem

**Responsibility:**
- Store energy (batteries)
- Regulate voltage for different subsystems
- Distribute power safely
- Monitor battery state

**Satisfies Requirements:**
- REQ-PWR-001 through REQ-PWR-004 (power requirements)
- NFR-REL-002 (reliability through isolation)

**Interfaces:**
- INPUT: [External charging port OR internal battery replacement]
- OUTPUT: Regulated power to Cameras
- OUTPUT: Regulated power to Sync Controller
- OUTPUT: Battery status indication

**Key Design Decisions:**
- [TBD: Centralized battery vs per-camera batteries?]
- [TBD: Battery chemistry - Li-ion, NiMH, alkaline?]
- [TBD: Voltage levels - 5V, 7.4V, 12V?]

**Detailed Design Reference:**
- See `04_Electrical_Design.md` § Power Architecture

---

#### Subsystem 4: Mechanical Housing

**Responsibility:**
- Protect electronics and cameras from water ingress
- Provide optical access (ports for camera lenses)
- Maintain structural integrity under pressure
- Control buoyancy
- Provide user interface access (button, LED visibility)
- Maintain camera baseline (stereo separation)

**Satisfies Requirements:**
- REQ-MECH-001 through REQ-MECH-006 (mechanical requirements)
- NFR-PORT-001 (travel size)

**Interfaces:**
- ENCLOSES: All electronic subsystems
- OPTICAL: Transparent ports for camera lenses
- MECHANICAL: Trigger button pass-through
- MECHANICAL: LED status window
- ENVIRONMENTAL: Waterproof seals

**Key Design Decisions:**
- [TBD: 3D printed vs CNC vs commercial housing?]
- [TBD: Material - polycarbonate, aluminum, ABS?]
- [TBD: Port type - dome or flat?]

**Detailed Design Reference:**
- See `05_Mechanical_Design.md` for complete housing design

---

#### Subsystem 5: Software Pipeline (Post-Processing)

<!--
💡 NOTE: This subsystem is EXTERNAL to the rig hardware.
Include it in system architecture because it's essential to the complete workflow.
-->

**Responsibility:**
- Offload images from SD cards
- Organize and rename image files
- Perform color correction (underwater white balance)
- Execute photogrammetry processing
- Generate 3D model outputs

**Satisfies Requirements:**
- REQ-SW-001 through REQ-SW-004 (software requirements)
- NFR-PERF-001 (processing throughput)

**Interfaces:**
- INPUT: SD cards from cameras
- INPUT: User configuration (dive number, location, parameters)
- OUTPUT: Organized image files
- OUTPUT: 3D model files (.OBJ, .PLY, .FBX)
- OUTPUT: Processing reports (QA metrics)

**Key Design Decisions:**
- [TBD: Commercial (Metashape) vs open-source (Meshroom)?]
- [TBD: Python-based automation?]
- [TBD: Cloud vs local processing?]

**Detailed Design Reference:**
- See `07_Software_Pipeline.md` for complete pipeline architecture

---

## 3. Interface Control Documents (ICDs)

<!--
📚 LEARNING: ICDs define HOW subsystems communicate.

Industry practice: For every interface, specify:
- Signal names and types
- Electrical characteristics (voltage, current)
- Timing requirements
- Connector types
- Failure modes

ICDs prevent integration nightmares: "It worked separately, why doesn't it work together?"

Format: ICD-[SUBSYSTEM1]-[SUBSYSTEM2]
Example: ICD-SYNC-CAM (Sync Controller to Camera interface)
-->

### ICD-001: Sync Controller ↔ Camera (Trigger Interface)

<!--
💡 CRITICAL: This is your most important interface!
Sync accuracy depends on this interface being well-defined.
-->

**Interface Type:** [TBD: Electrical signal, IR optical, or wireless]

**Direction:** Sync Controller → Camera

**Signals:**

| Signal Name | Type | Voltage | Timing | Description |
|:---|:---|:---|:---|:---|
| TRIGGER | [Digital/Analog/IR] | [TBD: e.g., 3.3V logic] | [TBD: pulse width] | Camera shutter trigger |
| [CONFIRMATION] | [Optional] | [TBD] | [TBD] | Camera ready/capture confirm |

<!--
💡 FILL IN AFTER CAMERA SELECTION:
Different cameras have different trigger protocols:
- Sony: IR remote or Multi-terminal (wired)
- Canon: IR remote or N3 connector
- Generic: Hot shoe, USB, GPIO

Research your chosen camera's trigger specification!
-->

**Electrical Characteristics:**

[After camera selection, fill in:]
- Voltage range: [min - max] V
- Current draw: [TBD] mA
- Input impedance: [TBD] Ω
- Trigger pulse width: [minimum duration] ms
- Rise/fall time: [if critical]

**Connector:**
- Type: [TBD: 2.5mm TRS jack, custom cable, IR LED, etc.]
- Pinout:
  ```
  [Pin 1: Function]
  [Pin 2: Function]
  [Pin 3: Ground]
  ```

**Timing Diagram:**

```
Button Press
     │
     ▼
Sync Controller Detects
     │
     ├─────────────────┐
     ▼                 ▼
Trigger Left      Trigger Right
     │                 │
     ▼                 ▼
Camera Fires      Camera Fires
     │                 │
     └────── Δt ───────┘
             ↑
      Must be < [TBD] ms
      (per REQ-SYNC-001)
```

**Failure Modes:**
- No camera response → Detect via timeout, illuminate error LED
- One camera only → Detect via missing confirmation, error LED
- Intermittent trigger → [How to detect and mitigate?]

**Test Procedure:**
- Validation: `TC-SYNC-001` (measure sync timing accuracy)
- Reference: `09_Test_Plan.md`

---

### ICD-002: Power Subsystem ↔ All Subsystems

**Interface Type:** Electrical power distribution

**Direction:** Power Subsystem → Cameras, Sync Controller

**Power Rails:**

| Rail Name | Voltage | Max Current | Consumers | Notes |
|:---|:---|:---|:---|:---|
| VBATT | [TBD: e.g., 7.4V Li-ion] | [TBD] A | [Direct from battery] | Unregulated battery voltage |
| VCC_CAM | [TBD: e.g., Camera native voltage] | [TBD] A | Left Camera, Right Camera | [Regulated or direct?] |
| VCC_MCU | [TBD: e.g., 3.3V or 5V] | [TBD] mA | Sync Controller | [Regulated LDO or buck converter] |

**Connectors:**
- [TBD: JST-XH, XT30, barrel jack, etc.]
- Wire gauge: [TBD: based on current - AWG table]

**Protection:**
- Fusing: [TBD: fuse type and rating for each rail]
- Reverse polarity: [TBD: diode, MOSFET, or keyed connector?]
- Overcurrent: [TBD: PTC, fuse, or MCU monitoring?]

**Startup Sequence:**
1. [Power applied]
2. [Regulator stabilization time]
3. [MCU boots]
4. [Cameras initialized]

**Shutdown Sequence:**
1. [Low battery detected]
2. [Warning indication]
3. [Graceful shutdown or hard cutoff?]

**Test Procedure:**
- Validation: `TC-PWR-001` (endurance), `TC-PWR-004` (isolation)

---

### ICD-003: Mechanical Housing ↔ Electronics

**Interface Type:** Physical mounting and environmental protection

**Environmental Specifications:**

| Parameter | Specification | Test Method |
|:---|:---|:---|
| Depth Rating | [TBD: e.g., 30m] | Pressure chamber (`TC-MECH-001`) |
| Temperature Range | [TBD: e.g., 0-30°C] | Thermal testing |
| Humidity (Internal) | <60% RH (with desiccant) | Monitor during dives |

**Mounting:**
- Camera mounting: [TBD: threaded insert, bracket, adhesive?]
- PCB mounting: [TBD: standoffs, enclosure clips?]
- Battery mounting: [TBD: Velcro, bracket, holder?]

**Cable Management:**
- Camera trigger cables: [routing path, strain relief]
- Power distribution: [wire harness, connectors]
- Entry points: [how cables pass through housing if needed]

**Sealing Strategy:**
- Primary seal: [TBD: O-ring size, material (NBR, Viton, silicone)]
- Backup seal: [TBD: secondary O-ring or none?]
- Penetrations: [TBD: how are cables/controls sealed?]

**Buoyancy:**
- Target: Neutral ±50g (per REQ-MECH-002)
- Adjustment method: [TBD: lead weights, syntactic foam]

**Test Procedure:**
- Validation: `TC-MECH-002` (buoyancy), `TC-MECH-001` (pressure test)

---

### ICD-004: Cameras ↔ SD Cards (Data Storage)

<!--
📚 LEARNING: Don't forget "passive" interfaces!
The camera-to-SD-card interface determines your data workflow.
-->

**Interface Type:** Physical media (removable storage)

**Media Specification:**
- Card type: SD, SDHC, SDXC
- Minimum speed class: [TBD: UHS-I, UHS-II for burst shooting]
- Minimum capacity: [TBD: calculated from REQ-IMG-005]

**File Format:**
- RAW format: [TBD: .ARW (Sony), .CR2 (Canon), .DNG (generic)]
- Typical file size: [TBD: e.g., 25MB/image for 24MP RAW]
- Directory structure: [How camera organizes files - DCIM/100MSDCF/]

**Capacity Calculation:**

```
Images per dive: [200 from REQ-IMG-005]
Cameras: 2 (left + right)
File size: [TBD] MB
Total: 200 × 2 × [TBD] MB = [XXXX] MB

Recommended card size: [Next standard size up, e.g., 128GB]
```

**Data Offload:**
- Method: [Remove SD cards, insert to PC via card reader]
- Connector: [SD card slot or USB adapter]
- Transfer speed: [USB 3.0 recommended for large datasets]

---

## 4. Architecture Decision Records (ADRs)

<!--
📚 LEARNING: ADRs document WHY you made major design decisions.

Industry best practice from software architecture, now used in hardware too.

Format:
- Context: What problem are we solving?
- Decision: What did we choose?
- Status: Proposed / Accepted / Deprecated / Superseded
- Consequences: What are the implications?

ADRs are IMMUTABLE: Once accepted, don't edit. If you change your mind,
create a new ADR that supersedes the old one. This preserves decision history.

Number ADRs sequentially: ADR-001, ADR-002, etc.
Store in /docs/decision_log/ for easy reference.
-->

<!--
💡 TIP: Create ADRs as you make decisions during trade studies.
Don't wait until the end - capture reasoning while it's fresh!

Each ADR should link to its supporting trade study in engineering_workbook.xlsx
-->

### ADR-001: [Example] Camera Trigger Mechanism

<!--
This is a TEMPLATE. Replace with your actual decision after trade study.
-->

**Status:** [Proposed / Accepted / Rejected]  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name - Systems Architect]

**Context:**

Cameras must be triggered synchronously to capture stereo pairs. Several trigger mechanisms exist:
- Infrared (IR) remote
- Wired electrical trigger
- Wireless (Bluetooth/WiFi)
- Software trigger (if cameras support API)

Requirements driving this decision:
- REQ-SYNC-001: Trigger timing accuracy ≤ [TBD] ms
- REQ-UI-001: Glove-operable controls
- NFR-COST-001: BOM ≤ $1,500

**Options Considered:**

1. **Infrared (IR) Trigger**
   - Pros: No physical connection, simple electronics
   - Cons: Line-of-sight required, limited range, camera must support IR
   - Cost: ~$5 (IR LED + driver)
   - Sync accuracy: ~10-50ms (depends on camera processing)

2. **Wired Electrical Trigger**
   - Pros: Reliable, fastest sync, works through housing
   - Cons: Requires cable penetrations (seal complexity)
   - Cost: ~$20 (cables, connectors)
   - Sync accuracy: <1ms (limited by camera shutter lag)

3. **Wireless (Bluetooth)**
   - Pros: No cables, flexible positioning
   - Cons: Complex firmware, power hungry, sync accuracy uncertain
   - Cost: ~$30 (Bluetooth modules)
   - Sync accuracy: 10-100ms (protocol latency)

**Trade Study Reference:**
- See `hardware/electrical/engineering_workbook.xlsx` → Sheet: "Trigger Trade Study"
- Pugh matrix scoring: Wired (85pts), IR (72pts), Wireless (45pts)

**Decision:**

[TBD: After completing trade study]

**Rationale:**

[Fill in after decision - explain why chosen option best meets requirements]

**Consequences:**

**Positive:**
- [Expected benefits]

**Negative:**
- [Trade-offs accepted]

**Risks:**
- [Identified risks and mitigation plans]

**Validation:**

- Test plan: `TC-SYNC-001` will measure actual sync accuracy
- Success criteria: Measured sync ≤ requirement
- If fails: [Fallback plan]

---

### ADR-002: [Template for Your Next Decision]

**Status:** Proposed  
**Date:** [When you make the decision]

**Context:**
[What problem does this solve? What requirements drive it?]

**Options Considered:**
[List 2-4 alternatives with pros/cons]

**Decision:**
[What you chose]

**Rationale:**
[Why this choice]

**Consequences:**
[Implications - good and bad]

---

<!--
💡 ACTION ITEMS: Create ADRs for these key decisions:

Priority 1 (Do during trade studies):
- ADR-00X: Camera selection (sensor size, model)
- ADR-00X: Trigger mechanism (IR, wired, etc.)
- ADR-00X: Housing approach (3D print, CNC, commercial)
- ADR-00X: Microcontroller platform (Arduino, ESP32, etc.)
- ADR-00X: Processing software (Metashape, Meshroom, etc.)

Priority 2 (Do during detailed design):
- ADR-00X: Battery chemistry and voltage
- ADR-00X: O-ring size and material
- ADR-00X: Port design (dome vs flat)
- ADR-00X: Firmware framework (Arduino, bare-metal, RTOS)

Create these as separate .md files in /docs/decision_log/ and reference here.
-->

---

## 5. Theory of Operation

<!--
📚 LEARNING: Theory of Operation explains how the system WORKS from end-to-end.

Think of this as a "user manual for engineers" - walk through the complete
workflow from power-on to final 3D model.

Format: Chronological sequence of events
Purpose: Helps you (and others) understand system behavior

This is different from requirements (WHAT) and architecture (HOW) - 
it's the STORY of how a typical operation unfolds.
-->

### 5.1 Power-On Sequence

<!--
Describe what happens when the system is first powered on.
-->

**Step 1: Initial Power Application**
- [User action: Install batteries / flip power switch]
- Power subsystem energizes
- Voltage regulators stabilize ([time estimate] ms)

**Step 2: Controller Initialization**
- Sync controller MCU boots
- Firmware initializes GPIO, timers, interrupts
- Self-test sequence: [TBD: check connected cameras?]
- Status LED: [Color/pattern indicating ready state]

**Step 3: Camera Initialization**
- Cameras power on ([camera-specific boot time])
- Cameras enter ready state (not sleep mode)
- [Optional: Controller detects camera presence via [method]]

**Step 4: System Ready**
- All subsystems operational
- Status indication: [Green LED solid, or specific pattern]
- System draws [TBD] mA in idle state

**Total Startup Time:** [TBD: estimate or measure]

---

### 5.2 Image Capture Sequence (Normal Operation)

<!--
This is the PRIMARY use case - the "happy path" of operation.
Corresponds to UC-001 from 01_Requirements.md.
-->

**Step 1: Trigger Initiation**
- **User Action:** Diver presses trigger button
- **Physical:** Mechanical button closes contact
- **Electrical:** GPIO pin goes LOW (or HIGH, depending on design)
- **Timing:** Button debounce period: [TBD: 50ms typical]

**Step 2: Controller Response**
- **Firmware:** Interrupt Service Routine (ISR) fires
- **Action:** Controller enters "TRIGGER" state
- **Timing:** ISR latency: <[TBD: 10-100μs depending on MCU]

**Step 3: Trigger Signal Generation**
- **Action:** Controller asserts trigger signals to BOTH cameras
- **Simultaneous:** Left and Right trigger signals generated [method: GPIO, IR pulse, etc.]
- **Timing:** Signal propagation: <[TBD: 1μs for electrical, ~ms for IR]

**Step 4: Camera Response**
- **Cameras:** Receive trigger signal
- **Processing:** Camera trigger delay: [TBD: camera-specific, often 20-100ms]
- **Action:** Shutter actuates, image sensor captures

**Step 5: Image Storage**
- **Cameras:** Process RAW data from sensor
- **Action:** Write to SD card
- **Timing:** Write time: [TBD: 1-3 seconds for RAW]
- **Metadata:** EXIF tags written (timestamp, exposure settings)

**Step 6: Confirmation & Reset**
- **[Optional]** Controller receives confirmation from cameras
- **Status LED:** Flash [color/pattern] to indicate success
- **State:** Return to READY state
- **Debounce:** Ignore button presses for [TBD: 500ms] to prevent double-trigger

**Total Capture Cycle Time:** [TBD: ~1-3 seconds including SD write]

**Sync Accuracy Achieved:** [To be measured in TC-SYNC-001]

---

### 5.3 Error Handling Sequences

<!--
📚 LEARNING: Real systems fail. Design for failure modes!

For each potential failure, define:
- How is it detected?
- What action is taken?
- How is user notified?
- How does system recover?
-->

**Error Case 1: Camera Not Responding**

**Detection:**
- Sync controller sends trigger
- [Method]: Timeout waiting for camera confirmation OR IR signal with no shutter sound

**System Action:**
- Illuminate error LED ([color/pattern], e.g., RED fast blink)
- [Optional]: Log error to [storage method]
- Do NOT increment image counter

**User Action:**
- Surface and check camera connections
- Power cycle system
- Verify camera batteries charged

**Recovery:**
- After fix, system returns to normal operation

---

**Error Case 2: SD Card Full**

**Detection:**
- [If camera provides feedback]: Camera signals error
- [If no feedback]: User discovers post-dive during offload

**System Action:**
- [If detectable]: Prevent further triggers, illuminate warning LED
- [If not]: No system action (user discovers later)

**User Action:**
- Replace SD card mid-dive (if accessible) OR end dive

**Prevention:**
- Pre-dive checklist: Verify SD cards formatted and empty

---

**Error Case 3: Low Battery**

**Detection:**
- Battery voltage drops below [TBD: threshold voltage]
- Detected by: [MCU ADC monitoring battery voltage OR dedicated fuel gauge IC]

**System Action:**
- Illuminate warning LED ([color/pattern], e.g., YELLOW slow blink)
- Continue operation (don't shut down immediately)
- [Optional]: Reduce LED brightness to conserve power

**User Action:**
- Finish current dive
- Replace batteries before next dive

**Cutoff:**
- At [TBD: critical voltage], system shuts down to prevent damage

---

### 5.4 Post-Dive Workflow

<!--
After the dive is complete, transition from HARDWARE workflow to SOFTWARE workflow.
-->

**Step 1: System Shutdown**
- [User action: Power off OR leave on until batteries deplete]
- Cameras finish writing any pending images
- Controller saves any logs [if applicable]

**Step 2: Housing Opening (See `08_Operations_Manual.md` for detailed procedure)**
- Rinse housing in freshwater
- Dry exterior completely
- Open housing seals
- Remove SD cards from both cameras

**Step 3: Data Offload (Software Pipeline Begins)**

See `07_Software_Pipeline.md` for complete workflow.

High-level steps:
1. Insert SD cards into PC
2. Run ingest script: `python ingest/offload_sd_cards.py --dive-number XX`
3. Script performs:
   - Copy files from SD cards
   - Extract EXIF timestamps
   - Rename files: LEFT_YYYYMMDD_HHMMSS.ARW, RIGHT_YYYYMMDD_HHMMSS.ARW
   - Verify LEFT count == RIGHT count
   - Organize into /data/dive_XX/00_raw/

**Step 4: Processing**
1. Color correction: Underwater white balance
2. Lens distortion correction (using calibration profiles)
3. Photogrammetry:
   - Load image pairs into Metashape/Meshroom
   - Align photos (feature detection and matching)
   - Build dense point cloud
   - Generate mesh
   - Apply textures
4. Export: 3D model file (.OBJ, .FBX, .PLY)

**Step 5: Validation & Storage**
- Review 3D model quality
- Archive RAW images (backup drive)
- Store processed models in project repository

---

## 6. Technology Stack

<!--
📚 LEARNING: Document all technologies, tools, and platforms used.

Why: Ensures reproducibility, helps with troubleshooting, identifies dependencies.

Format: Categorize by subsystem, list specific versions where critical.
-->

### 6.1 Hardware Components

**To Be Determined After Trade Studies**

Current candidates (placeholder - update after decisions):

| Component | Candidates | Selection Criteria | Status |
|:---|:---|:---|:---|
| **Cameras** | [List options researched] | Resolution, sync capability, low-light performance | [Not selected] |
| **Microcontroller** | Arduino Nano, ESP32, STM32, Raspberry Pi Pico | GPIO, timing accuracy, power consumption | [Not selected] |
| **Trigger Interface** | IR LED, wired GPIO, relay | Reliability, sync accuracy | [Not selected] |
| **Housing Material** | Polycarbonate, Aluminum, ABS (3D print) | Cost, waterproofing, fabrication | [Not selected] |
| **O-Rings** | NBR, Viton, Silicone (various AS568 sizes) | Chemical resistance, compression set | [Not selected] |
| **Power Source** | Li-ion (18650), NiMH (AA), Alkaline | Capacity, weight, safety | [Not selected] |

**Detailed specifications will be added after trade studies in `engineering_workbook.xlsx`**

---

### 6.2 Software Tools

**Firmware Development:**
- IDE: [TBD: Arduino IDE, PlatformIO, STM32CubeIDE]
- Language: C/C++
- Debugger: [TBD: Serial monitor, JTAG, etc.]

**Software Pipeline:**
- Language: Python 3.10+
- Key Libraries:
  - `rawpy` - RAW image decoding
  - `Pillow` - Image manipulation
  - `opencv-python` - Computer vision operations
  - `numpy` - Numerical processing
  - `exifread` - EXIF metadata extraction
- Photogrammetry Engine: [TBD: Agisoft Metashape vs Meshroom]

**CAD/Design:**
- Mechanical: [TBD: Fusion 360, SolidWorks, FreeCAD]
- Electrical: [TBD: KiCad, Eagle, Fritzing]
- Documentation: Markdown, Mermaid (diagrams)

**Version Control:**
- Git (for code and documentation)
- [Platform: GitHub, GitLab, local only?]

**Project Management:**
- [TBD: Notion, Trello, Excel, or just Markdown TODOs?]

---

### 6.3 Development Environment

**Required Tools:**
- Text editor/IDE for firmware and software
- CAD software for mechanical design
- [If custom PCB]: EDA tool for schematics
- Git for version control

**Testing Equipment:**
- Multimeter (voltage, continuity)
- Oscilloscope [if available - useful for timing validation]
- Power supply (benchtop for testing)
- [Optional]: Logic analyzer (for protocol debugging)

**Fabrication Resources:**
- 3D printer (for prototyping) OR access to 3D printing service
- [If CNC]: Access to machine shop OR CNC service (Protolabs, Xometry)
- Soldering station
- Basic hand tools

---

## 7. Design Constraints & Assumptions

<!--
📚 LEARNING: Pull constraints from 01_Requirements.md and expand with architectural implications.
-->

### 7.1 Technical Constraints

**Imposed by Physics:**
- Minimum sync timing limited by camera shutter lag (~20-50ms typical)
- Depth rating limited by material strength and seal design
- Battery capacity vs weight trade-off

**Imposed by Component Selection:**
- [After camera selection]: Specific trigger protocol required
- [After MCU selection]: GPIO count, processing speed
- [After housing]: Maximum size/weight based on fabrication method

**Imposed by Standards:**
- SD card specification (physical/electrical)
- USB specification (if used for power/data)
- O-ring standards (AS568 sizes)

---

### 7.2 Operational Constraints

**Environmental:**
- Operating temperature: [TBD: 0-30°C based on dive locations]
- Water salinity: Seawater (corrosion considerations)
- Visibility: >1m (photogrammetry fails in zero-vis)
- Depth: ≤40m (recreational diving limit)

**User:**
- Single operator (no support crew)
- Diver certification: Minimum Advanced Open Water
- Glove operation: 5mm neoprene or drysuit gloves

---

### 7.3 Key Assumptions

<!--
💡 CRITICAL: These are assumptions that, if wrong, could invalidate the design!
Mark as [VALIDATED] or [UNVALIDATED] as you research.
-->

**Technical Assumptions:**
- [UNVALIDATED] Camera trigger lag is consistent (not random) across captures
- [UNVALIDATED] SD card write speed is fast enough to avoid buffer overflow in burst mode
- [UNVALIDATED] 3D printed housing can achieve pressure rating with proper O-ring design

**Operational Assumptions:**
- [VALIDATED] Dive sites have adequate ambient light (no strobes required in V1)
- [UNVALIDATED] 60-minute battery life is sufficient for typical dive profile
- [UNVALIDATED] Neutral buoyancy can be achieved within ±200g tolerance

**Economic Assumptions:**
- [UNVALIDATED] Component availability (no supply chain disruptions)
- [UNVALIDATED] 3D printing cost ≤ $50 for housing prototype
- [UNVALIDATED] Metashape educational license is available OR Meshroom is sufficient

<!--
💡 ACTION: Update this section as you validate assumptions through research and testing!
-->

---

## 8. Risks & Mitigation Strategies

<!--
📚 LEARNING: Architecture-level risks are different from project-level risks.

Project risks: Schedule, budget, team (covered in 00_Context.md)
Architecture risks: Technical feasibility, integration challenges

Format: Risk → Impact → Likelihood → Mitigation
-->

| Risk ID | Risk Description | Impact | Likelihood | Mitigation Strategy |
|:---|:---|:---|:---|:---|
| ARCH-RISK-001 | Camera sync timing insufficient for photogrammetry | HIGH - System unusable | MEDIUM | Early prototype testing, validate requirement before committing to design |
| ARCH-RISK-002 | Housing leaks, destroys electronics | HIGH - Total failure | MEDIUM | Pressure testing to 1.5x depth, vacuum leak check before each dive |
| ARCH-RISK-003 | Buoyancy impossible to achieve (too heavy/light) | MEDIUM - Poor usability | LOW | Detailed buoyancy calculation early, design for ballast adjustment |
| ARCH-RISK-004 | Processing pipeline too slow (>8hr for 500 images) | MEDIUM - Workflow disruption | LOW | Benchmark early with sample data, consider cloud processing if needed |
| ARCH-RISK-005 | Camera baseline adjustment mechanism fails (flexes/shifts) | HIGH - 3D reconstruction inaccurate | MEDIUM | FEA analysis, robust locking mechanism, field testing under load |
| ARCH-RISK-006 | Chosen trigger protocol unreliable underwater | HIGH - Sync failures | MEDIUM | Bench test with water column between trigger and camera, have wired backup |

<!--
💡 TIP: Revisit this table after each design phase. Risks change as you make decisions!
-->

---

## 9. Future Architecture Evolution

<!--
📚 LEARNING: Good architecture is extensible.

Document what COULD be added in future versions without major redesign.
This helps you avoid "painting yourself into a corner."
-->

### 9.1 Version 1.0 (Current Scope)
- Manual trigger
- Post-dive processing only
- Fixed baseline (or limited adjustment)
- No environmental sensors

### 9.2 Version 2.0 (Potential Enhancements)

**Hardware Additions:**
- Depth sensor integration (log depth metadata)
- GPS module (for georeferencing above surface)
- Orientation sensors (IMU for roll/pitch/yaw)
- Artificial lighting (strobes for low-light)

**Firmware Enhancements:**
- Burst mode (continuous capture at X fps)
- Auto-bracketing (multiple exposures per trigger)
- Bluetooth connectivity (smartphone status monitoring)
- Data logging (sync timing, error counts)

**Software Enhancements:**
- Real-time preview (low-res model on dive computer)
- Cloud processing (offload compute-intensive tasks)
- AI-based image filtering (auto-reject blurry/unusable shots)
- Automated calibration (self-calibrating lens profiles)

**Mechanical Enhancements:**
- Motorized baseline adjustment (remote control)
- Modular ports (swap dome/flat easily)
- Quick-release camera mounts (tool-less swap)

---

## 10. Validation & Verification Plan Summary

<!--
📚 LEARNING: Architecture must be validated against requirements.

Reference the detailed test plan (`09_Test_Plan.md`) but summarize key validation points here.
-->

### 10.1 Architecture Validation

**How will we prove this architecture meets requirements?**

| Requirement Category | Validation Method | Reference |
|:---|:---|:---|
| Synchronization (REQ-SYNC-001) | Bench test: photograph millisecond timer | TC-SYNC-001 |
| Image Quality (REQ-IMG-*) | Capture calibration object, analyze resolution/quality | TC-IMG-* |
| Waterproofing (REQ-MECH-001) | Pressure chamber test to 1.5x rated depth | TC-MECH-001 |
| Buoyancy (REQ-MECH-002) | Underwater weighing in saltwater | TC-MECH-002 |
| Battery Life (REQ-PWR-001) | Endurance test with timelapse mode | TC-PWR-001 |
| 3D Reconstruction (NFR-PERF-002) | Process known-dimension object, measure accuracy | TC-PERF-002 |

### 10.2 Integration Testing Strategy

**Phase 1: Subsystem Testing**
- Test each subsystem independently
- Validate against interface specifications (ICDs)

**Phase 2: Integration Testing**
- Combine subsystems incrementally
- Verify interfaces work together
- Identify integration issues early

**Phase 3: System Testing**
- Complete end-to-end testing
- Validate against system requirements
- Field testing in realistic conditions

**Phase 4: Acceptance Testing**
- First production dive
- Process real dive data
- Validate against success metrics from 00_Context.md

---

## 11. Document Revision & Approval

<!--
📚 LEARNING: Architecture evolves. Track changes to maintain configuration control.
-->

**Author:** [Your Name]  
**Date Created:** [Date]

**Review & Approval:**
- [ ] **Product Manager (You):** Architecture addresses all requirements from `01_Requirements.md`
- [ ] **Electrical Engineer (You):** Electrical interfaces are feasible and well-defined
- [ ] **Mechanical Engineer (You):** Mechanical integration is practical
- [ ] **Firmware Engineer (You):** Firmware architecture is implementable
- [ ] **Software Engineer (You):** Software pipeline is reasonable

**Approval Date:** [Date approved]

**Change Control:**
- Major architecture changes (new subsystems, interface changes) require re-approval
- Minor changes (clarifications, updated ADRs) can be made with revision history note

---

## Revision History

| Version | Date | Author | Changes |
|:---|:---|:---|:---|
| 0.1 | 2026-02-12 | [Your Name] | Initial draft from template |
| | | | |

---

<!--
📚 FINAL LEARNING NOTES - SYSTEM ARCHITECTURE

Congratulations! You now have a comprehensive system architecture framework.

This document is the BRIDGE between requirements and implementation:
- Requirements say WHAT
- Architecture says HOW (at high level)
- Detailed design docs say HOW (specifically)

Key success factors:
1. **Traceability:** Every requirement maps to architecture, every architecture element maps to tests
2. **Decisions:** ADRs document WHY, not just WHAT
3. **Interfaces:** ICDs prevent integration nightmares
4. **Theory of Operation:** Tells the STORY of how it works

Next steps:
1. Complete trade studies (fill in [TBD] values)
2. Create ADRs for each major decision
3. Update subsystem sections as designs mature
4. Use this document as the "source of truth" for integration

In a professional setting, this document would be reviewed by:
- Lead engineers from each discipline
- Project manager (schedule/cost implications)
- Quality assurance (testability)

For your solo project, "future you" is the reviewer - make it clear enough
that you can come back to it in 6 months and understand your decisions!

This document will be referenced constantly during detailed design and build phases.
Invest time in keeping it updated and accurate.
-->
