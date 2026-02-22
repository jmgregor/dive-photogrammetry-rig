# Electrical Design Document

<!--
📚 LEARNING NOTES - WHAT IS AN ELECTRICAL DESIGN DOCUMENT?

This document defines the complete electrical system for the photogrammetry rig.
It answers: "How do we provide, distribute, and control electrical power and signals?"

Who writes this: Electrical Engineer (your PRIMARY LEARNING HAT!)
Who reads this:
- Firmware engineer (needs to know what hardware they're talking to)
- Mechanical engineer (needs to know PCB dimensions, connector locations, heat)
- Test engineer (you) - needs to know what to probe/measure

Industry context:
In a professional product, this document would live in an EE CAD tool (Altium, KiCad, 
Eagle). For a learning project, we'll capture the design intent here first, 
then create schematics as the design matures.

Why electrical design matters for safety:
- Lithium batteries can catch fire if mishandled
- Voltage mismatches can destroy cameras ($$$)
- Poor grounding causes noise → poor images
- Water + electricity = serious danger if seals fail

This is your PRIMARY learning area. Take extra time with the inline comments.
Don't rush - understanding WHY is more important than getting it done quickly.

📚 FUNDAMENTAL REFERENCE: "The Art of Electronics" (Horowitz & Hill) is the 
industry-standard EE reference. Get a copy or find it at the library.
Also useful: "Make: Electronics" (Platt) for hands-on learning.
-->

**Document Status:** [Not Started / Draft / In Review / Approved]  
**Version:** 0.1  
**Last Updated:** 2026-02-12  
**Owner:** [Your Name] - Electrical Engineer  
**Phase:** 0 - Project Definition

---

## ⚠️ PREREQUISITES BEFORE FILLING THIS DOCUMENT

- [ ] `01_Requirements.md` completed (power budget requirements defined)
- [ ] `02_System_Architecture.md` reviewed (understand all subsystems needing power/signals)
- [ ] ADR-001: Camera Selection completed (determines trigger interface and power draw)
- [ ] ADR-003: Microcontroller Selection completed (determines control circuit)
- [ ] ADR-004: Trigger Mechanism completed (is the main electrical design driver!)
- [ ] ADR-007: Battery Architecture completed (determines power source)
- [ ] Camera sync trigger interface researched (voltage levels, timing from camera manual)

**⚠️ SAFETY WARNING: This is a waterproof system with lithium batteries.**  
**Before building anything, read Section 2.5 (Safety Architecture) completely.**

---

## Document Purpose

This document defines the electrical design for the Underwater Photogrammetry Rig, including:
- Power architecture and budget analysis
- Battery selection and management
- Trigger circuit design and timing
- Signal routing between subsystems
- Connector selection for underwater use
- Safety systems (fusing, isolation, ESD protection)
- PCB layout guidelines or breadboard wiring plan

**Related Documents:**
- `01_Requirements.md` - Power and electrical requirements (REQ-PWR-*, REQ-ELEC-*)
- `02_System_Architecture.md` - Interface Control Documents (ICDs)
- `03_Camera_Architecture.md` - Camera trigger interface requirements
- `05_Mechanical_Design.md` - Cable penetrators, housing constraints
- `06_Firmware_Architecture.md` - What the microcontroller does
- `docs/decision_log/ADR-003_Microcontroller.md` - MCU decision
- `docs/decision_log/ADR-004_Trigger_Mechanism.md` - Trigger decision
- `docs/decision_log/ADR-007_Battery_Architecture.md` - Battery decision

---

## Table of Contents

1. [Requirements Summary](#1-requirements-summary)
2. [Power Architecture](#2-power-architecture)
3. [Power Budget Analysis](#3-power-budget-analysis)
4. [Trigger Circuit Design](#4-trigger-circuit-design)
5. [Microcontroller Interface](#5-microcontroller-interface)
6. [Signal Routing and Integrity](#6-signal-routing-and-integrity)
7. [Connector Selection](#7-connector-selection)
8. [Safety Architecture](#8-safety-architecture)
9. [PCB Layout / Wiring Plan](#9-pcb-layout--wiring-plan)
10. [Interface Specifications](#10-interface-specifications)
11. [Validation Plan](#11-validation-plan)
12. [Bill of Materials](#12-bill-of-materials)
13. [Open Questions](#13-open-questions)
14. [Next Steps](#14-next-steps)

---

## 1. Requirements Summary

<!--
📚 LEARNING: Pull electrical requirements from 01_Requirements.md.
Electrical engineering is ALL about requirements - voltages, currents, timing.
If you can't put a number on a requirement, it's not specific enough.
-->

### 1.1 Power Requirements

| Req ID | Requirement | Value | Rationale |
|:-------|:------------|:------|:----------|
| REQ-PWR-001 | Total system runtime | [TBD] minutes | Dive duration |
| REQ-PWR-002 | Camera power | [TBD] W each | From camera spec sheet |
| REQ-PWR-003 | Strobe guide number (power) | [TBD] W·s | Lighting requirement |
| REQ-PWR-004 | Battery capacity | [TBD] Wh | Calculated from budget |
| REQ-PWR-005 | Battery form factor | [TBD] | Fits in housing |
| REQ-PWR-006 | Battery depth rating | [TBD] m | At least max dive depth |

### 1.2 Electrical Interface Requirements

| Req ID | Requirement | Value | Rationale |
|:-------|:------------|:------|:----------|
| REQ-ELEC-001 | Sync accuracy | [TBD] ms | REQ-IMG-005 drives this |
| REQ-ELEC-002 | Trigger voltage | [TBD] V | Camera input spec |
| REQ-ELEC-003 | Trigger isolation | [TBD] | Camera ground isolation? |
| REQ-ELEC-004 | ESD protection level | [TBD] kV | Handling environment |

---

## 2. Power Architecture

<!--
📚 LEARNING: "Power Architecture" defines how electrical energy flows from 
source (battery) to loads (cameras, MCU, lights, etc.).

Key decisions in power architecture:
1. How many battery cells? (determines voltage)
2. What voltages do loads need? (determines regulators needed)
3. How to distribute power? (star topology vs bus)
4. How to protect loads? (fuses, voltage limits)

Let's learn the fundamentals first.
-->

### 2.1 Electrical Fundamentals Review

<!--
📚 LEARNING: The Three Fundamental Electrical Quantities

VOLTAGE (V) = electrical "pressure" - measured in Volts
- Like water pressure in a pipe
- Drives current through resistances
- Sources: batteries, regulators

CURRENT (I) = flow of charge - measured in Amperes (Amps, A)
- Like flow rate of water in a pipe
- Drawn by loads (cameras, MCU, LEDs)
- Current flows FROM higher potential TO lower potential through external circuit

RESISTANCE (R) = opposition to current flow - measured in Ohms (Ω)
- Like friction in a pipe
- Every wire has some resistance (usually very small)
- OHM'S LAW: V = I × R (this is everything in DC circuits!)

POWER (P) = rate of energy transfer - measured in Watts (W)
- P = V × I (Watts = Volts × Amps)
- P = I² × R (power dissipated in a resistor)
- Battery capacity in Wh = Volts × Amp-hours

ENERGY (E) = power over time - measured in Watt-hours (Wh) or Joules (J)
- E = P × t
- 1 Wh = 3600 J
- Battery pack: "10Wh" means it can deliver 1W for 10 hours, or 10W for 1 hour

WORKED EXAMPLE:
Camera draws 2A at 5V:
  Power = 5V × 2A = 10W
  For 60-minute dive: Energy = 10W × 1h = 10 Wh per camera
  For 2 cameras: 20 Wh just for cameras

This is why you need a power budget! (Section 3)
-->

### 2.2 Lithium Battery Technology

<!--
📚 LEARNING: Lithium batteries are the most practical for portable underwater equipment.
There are TWO main lithium chemistries, and they are NOT interchangeable!

LITHIUM ION (Li-Ion):
- Nominal voltage: 3.6-3.7V per cell
- Charged voltage: 4.2V per cell
- Discharged cutoff: 3.0V per cell
- Energy density: HIGH (~200-250 Wh/kg)
- Examples: 18650 cells (like laptop batteries), camera batteries (NP-FW50, etc.)
- Safety: Good if properly managed, serious fire risk if overcharged/shorted

LITHIUM IRON PHOSPHATE (LiFePO4):
- Nominal voltage: 3.2V per cell
- Charged voltage: 3.6V per cell
- Discharged cutoff: 2.5V per cell
- Energy density: Lower (~120 Wh/kg) - heavier than Li-Ion
- Safety: MUCH safer - very hard to ignite, more forgiving of abuse
- Examples: Some RC batteries, solar storage systems
- Great for applications where safety > weight

For underwater in a sealed housing, LiFePO4 is worth considering despite lower energy 
density, because a fire inside a sealed housing has nowhere to go.

CELL CONFIGURATIONS:
- "xS" = cells in Series: multiplies voltage (2S = 2 cells in series = 7.2V nominal Li-Ion)
- "xP" = cells in Parallel: multiplies capacity in Ah
- "2S2P" = 2 series × 2 parallel = 4 cells total

BATTERY MANAGEMENT SYSTEM (BMS):
- Monitors individual cell voltages
- Prevents overcharge (>4.2V/cell for Li-Ion)
- Prevents over-discharge (<3.0V/cell for Li-Ion)
- Prevents overcurrent (short circuit protection)
- CRITICAL for safety: Never use Li-Ion without a BMS!

💡 TIP: For a learning project, consider starting with a commercial Li-Ion pack 
that already has an integrated BMS (like 18650 packs from Fenix or similar).
Rolling your own battery pack is an advanced step - do commercial first!
-->

**Selected Battery Chemistry:** [TBD - Complete ADR-007]  
**Cell Configuration:** [TBD] S [TBD] P  
**Nominal Pack Voltage:** [TBD] V  
**Capacity:** [TBD] Ah ([TBD] Wh)  
**BMS Integrated:** [TBD - Yes/No, if No explain why and what protection used]  
**Physical Form Factor:** [TBD - 18650 cells, custom pack, commercial pack]

### 2.3 Voltage Regulation Architecture

<!--
📚 LEARNING: Most electronics need a STABLE voltage, not the varying voltage of a battery.
As a lithium battery discharges from 4.2V to 3.0V per cell, load voltages would swing.
Voltage regulators maintain constant output despite varying input and output current.

TWO MAIN TYPES OF REGULATORS:

LINEAR REGULATORS (LDO = Low-Dropout):
- Simple: input → regulator → output + heat
- Output is always LOWER than input
- Dropout voltage: minimum (V_in - V_out) to stay in regulation
- Efficiency = V_out / V_in (the rest is wasted as heat!)
- Example: 7805 gives 5V from any input 7V+. At 1A: wastes (7-5)×1 = 2W as heat!
- Good for: Low current loads (<100mA), where simplicity matters more than efficiency
- Bad for: High current, or where V_in is only slightly above V_out

SWITCHING REGULATORS (BUCK / BOOST / BUCK-BOOST):
- More complex: uses inductor, capacitor, switching transistor
- BUCK (step-down): converts higher voltage to lower voltage (e.g., 12V → 5V)
- BOOST (step-up): converts lower voltage to higher voltage (e.g., 3.3V → 5V)
- BUCK-BOOST: can step up or down (needed when V_in varies around V_out)
- Efficiency: typically 85-95% (much less heat wasted!)
- Good for: Battery systems, high current loads
- Complexity: More components, potential RF noise (switching frequency interference)

For a battery-powered system, BUCK converters are the standard choice.

WORKED EXAMPLE:
Battery: 2S Li-Ion = 8.4V charged, 6.0V discharged
Camera needs: 5V at 2A = 10W

Linear regulator approach:
  At full charge: Efficiency = 5/8.4 = 60%, wastes 40% as heat
  Power wasted at 8.4V: (8.4-5)×2 = 6.8W as heat (needs big heatsink!)
  Acceptable? Probably not.

Buck regulator approach:
  Efficiency ≈ 90%
  Power wasted: 10W/0.9 - 10W = 1.1W as heat (tiny heatsink or none)
  Acceptable: Yes!

CONCLUSION: Use switching buck regulators for camera power.
Linear regulators fine for MCU (typically <500mA) if dropout allows it.
-->

**Power Rail Architecture:**

| Rail Name | Voltage | Regulator Type | Max Current | Loads | Notes |
|:----------|:--------|:---------------|:------------|:------|:------|
| Main Bus | [TBD] V | Battery direct | [TBD] A | All loads via regulators | Battery pack output |
| CAM_PWR | [TBD] V | [TBD - buck] | [TBD] A | Camera L, Camera R | May need separate rails |
| MCU_PWR | [TBD] V | [TBD - LDO] | [TBD] mA | Microcontroller, peripherals | 3.3V typical for modern MCUs |
| STROBE_PWR | [TBD] V | [TBD - direct?] | [TBD] A | Strobe capacitor charging | High peak current |
| TRIG_SIG | [TBD] V | [TBD] | [TBD] mA | Trigger signals to cameras | Low current signal |

<!--
⚠️ COMMON MISTAKE: Forgetting that switching regulators need input capacitors.
Buck converters draw pulsed current from their input (at switching frequency ~100kHz-2MHz).
Without input capacitors, this pulsed current causes voltage ripple on the main bus.
This ripple can corrupt ADC readings or cause MCU resets.
Rule of thumb: At least 100μF input capacitor per buck converter.

⚠️ COMMON MISTAKE: Sharing ground between isolated subsystems.
If camera A and camera B share a common ground through your MCU,
and the trigger circuit introduces a glitch, it may appear on both cameras simultaneously.
This can cause electromagnetic interference issues.
Consider optical isolation for trigger signals (Section 4).
-->

### 2.4 Power Distribution Plan

<!--
📚 LEARNING: "Power distribution" is how you physically route power from battery to loads.
Two main topologies:

STAR (RADIAL): Each load has its own wire directly from the distribution point
- Advantage: Load currents don't interact (no voltage drop coupling)
- Advantage: Easy to fuse individually
- Disadvantage: More wiring
- Best for: Safety-critical loads, mixed voltages

BUS (DAISY CHAIN): Loads share a common power rail wire
- Advantage: Simpler wiring
- Disadvantage: Current from all loads flows through main wire (voltage drop!)
- Disadvantage: One load's behavior affects all others
- Best for: Low-power uniform loads

For this system, RECOMMEND: Star topology from main distribution point.
Each regulated output has its own run to its load(s).
-->

**Distribution Topology:** [TBD - Recommend: Star topology from central PCB]  
**Main Distribution Point:** [TBD - central PCB, or distribution bus bar]  
**Wire Gauge Selection:** See Section 9 (power wire sizing guide below)

### 2.5 Safety Architecture

<!--
📚 LEARNING: Electrical safety in a sealed underwater housing is critical.
If something goes wrong INSIDE the housing (short circuit, overcharge), 
the consequences can range from ruined equipment to fire or explosion.

FUSING REQUIREMENTS:
A fuse is a sacrificial element that melts if current exceeds its rating.
It protects wiring and equipment from damage due to short circuits.

Sizing a fuse:
1. Determine maximum NORMAL operating current for the circuit
2. Choose fuse rated at 1.5-2× normal current (allows for startup surges)
3. Fuse wire must be rated HIGHER than the fuse (wire doesn't burn, fuse does)
4. Place fuse as close to the power SOURCE as possible (protects the wire run)

Example:
Camera draws 2A normal, 3A peak during startup
Fuse rating: 3A × 1.5 = 4.5A → choose 4A or 5A automotive fuse
Wire must handle at least 5A continuously (16 AWG for short runs)

ISOLATION REQUIREMENTS:
"Galvanic isolation" means two circuits share NO common electrical path.
Used when:
- Connecting devices with different ground references
- Preventing current loops that cause noise
- Safety separation (mains voltage from low voltage)

For trigger circuits, optical isolation (optocoupler) is common:
Input side: LED with current-limiting resistor
Output side: Phototransistor switches the camera trigger
Benefit: MCU and camera have no electrical connection - just light!

BATTERY PROTECTION (in addition to BMS):
1. Charge-only fuse: Prevent overcurrent during charging
2. Discharge fuse: Protect against short circuit during operation
3. Physical protection: Prevent battery from moving and chafing wires
4. Thermal monitoring: Detect temperature anomalies (optional but good practice)

WATER INGRESS RESPONSE:
If water enters housing (seal failure), electrical hazards include:
- Short circuits via water bridging conductors
- Galvanic corrosion of exposed metals
- Electrolytic damage to PCB traces
- Lithium battery contact with water → violent reaction!

Design strategies:
- Conformal coat PCBs (silicone or acrylic coat)
- Potting compound for critical circuits
- Water detection circuit (simple conductivity sensor between exposed pads)
- Automatic shutdown on water detect (requires MCU awareness)
-->

**Fuse Plan:**

| Circuit | Max Normal Current | Fuse Rating | Fuse Type | Location |
|:--------|:------------------|:------------|:----------|:---------|
| Main battery output | [TBD] A | [TBD] A | [TBD - blade, glass, PTC] | At battery + terminal |
| Camera L power | [TBD] A | [TBD] A | [TBD] | At distribution point |
| Camera R power | [TBD] A | [TBD] A | [TBD] | At distribution point |
| MCU power | [TBD] mA | [TBD] mA | [TBD] | At distribution point |
| Strobe trigger | [TBD] mA | [TBD] mA | [TBD] | At strobe connector |

**Isolation Plan:**

| Signal | Isolation Required? | Method | Reason |
|:-------|:-------------------|:-------|:-------|
| Camera trigger signal | [TBD] | [TBD - optocoupler?] | Camera ground isolation |
| Battery charge input | [TBD] | [TBD] | External charger isolation |
| Water detect sensor | [TBD] | [TBD] | Low energy, high sensitivity |

**Water Detection:**  
**Method:** [TBD - conductivity probe, capacitive, none]  
**Response:** [TBD - alarm only, automatic shutdown, LED indicator?]

---

## 3. Power Budget Analysis

<!--
📚 LEARNING: A power budget is a systematic accounting of energy IN vs energy OUT.
It's like a financial budget, but for electrons instead of dollars.

Why it matters:
- Ensures battery capacity is sufficient for target dive time
- Identifies the biggest power consumers (prioritize efficiency there)
- Prevents the embarrassing failure mode of "battery died mid-dive"

How to build one:
1. List every electrical load in the system
2. Estimate power draw (from datasheets, measurements, or calculations)
3. Estimate duty cycle (is it on 100% of the time? or only sometimes?)
4. Calculate average power = peak power × duty cycle
5. Sum all average powers = total average system power
6. Battery capacity (Wh) ÷ total average power (W) = runtime (h)

Add 20% margin for safety (batteries don't deliver full rated capacity in cold water).
Puget Sound water temperatures: 8-12°C. Cold reduces Li-Ion capacity ~15-25%!
-->

### 3.1 Load Inventory

| Load | Peak Power (W) | Duty Cycle (%) | Avg Power (W) | Notes |
|:-----|:--------------|:---------------|:--------------|:------|
| Camera L (active) | [TBD] | [TBD] | [TBD] | From datasheet |
| Camera R (active) | [TBD] | [TBD] | [TBD] | Same as Camera L |
| Camera L (standby) | [TBD] | [TBD] | [TBD] | Between captures |
| Camera R (standby) | [TBD] | [TBD] | [TBD] | |
| Microcontroller | [TBD] | ~100% | [TBD] | Active during dive |
| Trigger circuit | [TBD] | <1% | [TBD] | Only fires at capture |
| Status LEDs | [TBD] | [TBD] | [TBD] | System status indicator |
| Strobe L (charging) | [TBD] | [TBD] | [TBD] | Avg recycle power |
| Strobe R (charging) | [TBD] | [TBD] | [TBD] | |
| Water detect sensor | [TBD] | ~100% | [TBD] | If implemented |
| Voltage regulators (losses) | [TBD] | ~100% | [TBD] | Regulator efficiency losses |
| **TOTAL** | | | **[TBD] W** | **Sum of avg power** |

### 3.2 Runtime Calculation

<!--
📚 LEARNING: Battery capacity in Wh is the fundamental metric.
But manufacturers rate batteries at ideal conditions (20°C, slow discharge).
Real-world derating factors:

Temperature derating (Li-Ion):
- 20°C: 100% capacity
- 10°C: ~85% capacity  
- 0°C: ~70% capacity
- -10°C: ~50% capacity

Puget Sound dive temp ~10°C → apply ~85% capacity factor

Discharge rate derating (Peukert effect):
- High discharge rates reduce effective capacity
- At 1C rate (discharge in 1 hour): ~100% capacity
- At 2C rate (discharge in 30 min): ~90-95% capacity
- For photogrammetry dives, likely 0.5-1C, so minimal derating needed
-->

```
POWER BUDGET CALCULATION:

Total average system power: P_avg = [TBD] W
Target dive time: t_dive = [TBD] minutes = [TBD] hours

Raw energy required: E_raw = P_avg × t_dive = [TBD] W × [TBD] h = [TBD] Wh

Derating factors:
  Cold temperature (Puget Sound ~10°C): × 0.85
  Design margin: × 1.20 (20% margin)
  
Derated energy required: E_required = [TBD] Wh × (1/0.85) × 1.20 = [TBD] Wh

Battery selection requirement: Capacity ≥ [TBD] Wh

Available capacity check (after battery selected from ADR-007):
  Battery rated capacity: [TBD] Wh
  Derated capacity at 10°C: [TBD] Wh × 0.85 = [TBD] Wh
  Margin: [TBD] Wh - [TBD] Wh = [TBD] Wh  ([TBD]%)
  → Design OK if margin > 20%
```

### 3.3 Charging System

<!--
📚 LEARNING: Li-Ion batteries require a specific charging algorithm called "CC-CV":
  CC Phase (Constant Current): Charge at fixed current until voltage reaches 4.2V/cell
  CV Phase (Constant Voltage): Hold at 4.2V while current tapers to ~10% of rated
  Then STOP charging (don't leave at 4.2V indefinitely → degrades battery)

Most commercial Li-Ion packs include a charge management IC that handles this.
If you build a custom pack, you MUST include a charger IC (TP4056 for single cell,
or DW01/BQ2946x series for multi-cell packs).

Surface charging approach options:
1. External charger: Remove battery and charge with dedicated charger
   - Pro: Simple housing, no charging port
   - Con: Must open housing to charge (O-ring wear over time!)
   
2. Charging port on housing: Waterproof connector allows charging without opening
   - Pro: Reduce housing opening frequency
   - Con: More connectors = more potential leak paths
   - Con: Need waterproof charging connector (SubConn, IMPULSE, or DIY)

3. Wireless charging (Qi standard):
   - Pro: No connector penetration
   - Con: Limited range, alignment-sensitive, adds cost and complexity

For a first build: Option 1 (external charger, remove battery) is safest and simplest.
-->

**Charging Method:** [TBD - Complete ADR-007]  
**Charger Requirements:** [TBD] V, [TBD] A max charge current  
**Expected Charge Time:** [TBD] hours (capacity / charge current)  
**Charging Connector (if surface charge):** [TBD]

---

## 4. Trigger Circuit Design

<!--
📚 LEARNING: The trigger circuit is the most critical signal circuit in this system.
It must simultaneously fire both cameras within the sync accuracy budget from Section 5 of 03_Camera_Architecture.md.

This section will be your most intensive EE learning experience.
We'll build up the design from first principles.
-->

### 4.1 Trigger Circuit Requirements

| Parameter | Requirement | Source |
|:----------|:------------|:-------|
| Sync accuracy | [TBD] ms | REQ-IMG-005, Q-001 |
| Trigger voltage (camera input) | [TBD] V | Camera spec, ADR-001 |
| Trigger current (camera input) | [TBD] mA | Camera spec |
| Trigger pulse width | [TBD] ms minimum | Camera spec |
| MCU trigger output voltage | [TBD] V | ADR-003 (MCU selection) |
| Electrical isolation required | [TBD] | Risk assessment |
| Number of outputs | 2 (one per camera) | System architecture |

### 4.2 Trigger Signal Path

<!--
📚 LEARNING: Let's trace the trigger signal from user action to camera shutter.

USER PRESSES BUTTON
    ↓
MCU GPIO reads button press (digital input)
    ↓
MCU sets trigger GPIO high (or sends PWM pulse)
    ↓
[Optional] Level shifter if MCU voltage ≠ camera trigger voltage
    ↓
[Optional] Optocoupler for isolation
    ↓
[Optional] Transistor to source/sink adequate current
    ↓
Camera trigger input receives signal
    ↓
Camera captures image (with some latency)

Each step adds latency and potentially jitter. Let's analyze each:

MCU GPIO LATENCY:
- Software interrupt + output: ~1-100μs depending on MCU and code
- Hardware timer output: ~1μs (much more precise!)
- RECOMMENDATION: Use hardware timer output, not software bit-bang

LEVEL SHIFTING:
- If MCU runs at 3.3V and camera needs 5V trigger, need level shifter
- Simple N-MOSFET level shifter or dedicated IC (e.g., TXB0101, BSS138)
- Adds ~10-100ns, negligible

OPTOCOUPLER (if isolation needed):
- LED on input side, phototransistor on output side
- Input: current through LED (need current limiting resistor)
- Output: transistor switches, can drive camera trigger
- Propagation delay: 5-50μs typical (check datasheet!)
- This can be significant for your sync budget!
- High-speed optocouplers (e.g., 6N137) have lower propagation delay (~60ns)
- Standard optocouplers (4N35, PC817) have higher delay (~3-18μs)
- CRITICAL: Both cameras need IDENTICAL optocouplers from same batch for matched delay

TRANSISTOR DRIVER (if camera needs more current than MCU can source):
- MCU GPIO: typically 4-40mA max
- If camera trigger needs more: use NPN transistor (e.g., 2N2222, BC547)
- Transistor adds essentially no delay (~ns)
-->

**Trigger Signal Path:**

```
[User Button] → [MCU GPIO] → [Level Shifter?] → [Optocoupler?] → [Camera Trigger]
                                  ↓                   ↓
                              [TBD - Y/N]          [TBD - Y/N]
                              
Timing analysis:
- MCU GPIO response: [TBD] μs (use hardware timer)
- Level shifter delay: [TBD] μs (if used)
- Optocoupler delay: [TBD] μs (use matched pair from same batch!)
- Total signal path latency: [TBD] μs
- Latency MISMATCH between cameras: < [TBD] μs (sync budget)
```

### 4.3 Optocoupler Circuit Design

<!--
📚 LEARNING: DETAILED OPTOCOUPLER CIRCUIT DESIGN

An optocoupler (photocoupler, opto-isolator) passes signal via light, not electricity.
This isolates the MCU ground from the camera ground.

BASIC CIRCUIT:
                    Vcc (MCU side)
                         |
              R_in        |
MCU GPIO ----[===]----[LED|PHOTOTRANS]---- Camera Trigger
                               |
                              GND (Camera side - separate from MCU GND!)

CALCULATING R_in (input current limiting resistor):
1. Look up LED forward voltage (Vf) in optocoupler datasheet (typically 1.0-1.4V)
2. Decide on LED forward current (If) - need enough for reliable switching
   - Typical: 5-20mA for standard optocouplers
   - Check datasheet for "recommended If"
3. R_in = (Vcc - Vf) / If

WORKED EXAMPLE:
MCU Vcc = 3.3V, Vf = 1.2V, If = 10mA
R_in = (3.3 - 1.2) / 0.010 = 2.1 / 0.010 = 210 Ω → choose 220Ω (nearest standard value)
Power in resistor: P = (3.3-1.2)² / 220 = 0.020W → 1/8W resistor is fine

CALCULATING R_out (output pull-up or pull-down resistor):
1. Determine camera trigger voltage (Vcam)
2. Determine camera trigger logic:
   - Active low? Camera fires when signal pulled to GND
   - Active high? Camera fires when signal pulled to Vcam
3. Choose phototransistor saturation current
4. R_out sized for proper logic levels

⚠️ CAUTION: Verify camera trigger logic from datasheet or community research.
Wrong logic (active high vs low) means the camera triggers constantly or never!

CTR (Current Transfer Ratio):
CTR = (I_out / I_in) × 100%
A CTR of 100% means for 10mA LED current, you get 10mA transistor current.
Standard optocouplers: CTR = 20-400% (highly variable, select grade if needed!)
-->

**Selected Optocoupler:** [TBD - after ADR-004, if isolation is chosen]

**Input Circuit:**

| Component | Value | Calculation | Notes |
|:----------|:------|:------------|:------|
| R_in | [TBD] Ω | ([TBD]V - [TBD]V) / [TBD]mA | Current limiter |
| R_in power rating | [TBD] W | ([TBD]V)² / [TBD]Ω | Must derate |
| LED forward voltage (Vf) | [TBD] V | From datasheet | |
| LED forward current (If) | [TBD] mA | Chosen for reliable switching | |

**Output Circuit:**

| Component | Value | Calculation | Notes |
|:----------|:------|:------------|:------|
| R_out | [TBD] Ω | [TBD] | Pull-up or pull-down |
| Phototransistor Ic | [TBD] mA | CTR × If | Must exceed camera threshold |
| Camera trigger voltage | [TBD] V | From camera spec | |
| Camera trigger logic | [TBD] | Active high/low | |

### 4.4 Direct Trigger Circuit (Alternative to Optocoupler)

<!--
📚 LEARNING: If isolation is not required (cameras and MCU share ground safely),
a simpler direct trigger circuit may be sufficient.

SIMPLE MOSFET TRIGGER:
               Vdd (camera trigger supply)
                         |
                        [R_pullup]
                         |
MCU GPIO ----[R_gate]----[Gate]
                         [MOSFET N-Channel]
                         |
                        Source ---- GND (shared with camera)

When MCU GPIO goes HIGH: MOSFET turns on, pulls trigger line LOW (active low camera)
When MCU GPIO goes LOW: MOSFET turns off, trigger line floats HIGH via R_pullup

MOSFET SELECTION for signal switching:
- N-channel enhancement mode
- Vgs(th) < MCU output voltage (must turn on fully with MCU's 3.3V)
- ID > required switch current (usually >100mA for safety margin)
- Examples: 2N7000, BS170, IRLZ44N

MOSFET sizing:
- On resistance (Rds_on): For small signal, doesn't matter much
- Gate threshold (Vgs_th): CRITICAL - must be less than MCU GPIO voltage
  - Logic-level MOSFETs: Vgs_th < 2V (needed for 3.3V MCU!)
  - Standard MOSFETs: Vgs_th 2-4V (works with 5V MCU only)
  
⚠️ COMMON MISTAKE: Using a standard MOSFET with a 3.3V MCU.
If Vgs_th = 3V and MCU outputs 3.3V, the MOSFET is barely on (high Rds_on, dissipates heat).
ALWAYS check Vgs_th against your MCU's output voltage!
-->

**Direct Trigger Circuit (if chosen):**

| Component | Value | Notes |
|:----------|:------|:------|
| MOSFET | [TBD] | Logic-level N-channel |
| R_gate | [TBD] Ω | Gate isolation resistor (100-1k typical) |
| R_pullup | [TBD] Ω | Sized for camera trigger input current |
| Protection Diode | [TBD] | If inductive load possible |

---

## 5. Microcontroller Interface

<!--
📚 LEARNING: The microcontroller (MCU) is the "brain" of the trigger system.
It reads button inputs, manages timing, fires trigger outputs, and handles status LEDs.

This section defines what the MCU needs to do from an electrical perspective.
The FIRMWARE (what it runs) is defined in 06_Firmware_Architecture.md.
-->

### 5.1 MCU Selection Summary

**Selected MCU:** [TBD - Complete ADR-003]  
**ADR Reference:** `docs/decision_log/ADR-003_Microcontroller.md`  
**Supply Voltage:** [TBD] V  
**GPIO Voltage:** [TBD] V (may differ from supply voltage)

### 5.2 MCU I/O Requirements

<!--
📚 LEARNING: "GPIO" = General Purpose Input/Output
Most MCU pins can be configured as either input OR output.

INPUT types:
- Digital input: HIGH or LOW (like a button or digital sensor)
- Analog input (ADC): Reads a voltage (like battery level)
- Special input: UART RX, SPI MISO, I2C SDA, etc.

OUTPUT types:
- Digital output: Drive HIGH or LOW (like controlling a relay)
- PWM: Pulse-width modulated signal (variable duty cycle square wave)
- Special output: UART TX, SPI MOSI/SCK, I2C SDA/SCL, etc.

For each I/O, define:
- Direction: Input or Output
- Logic level: 3.3V or 5V
- Maximum current (outputs): Don't exceed GPIO drive capability
- Pull-up/pull-down: Many inputs need a resistor to define idle state
-->

| Pin Function | Direction | Type | Logic | Current | Notes |
|:-------------|:----------|:-----|:------|:--------|:------|
| Shutter trigger button | Input | Digital | [TBD] V | ~1mA | Add pull-up resistor |
| Power button | Input | Digital | [TBD] V | ~1mA | Add pull-up resistor |
| Camera A trigger out | Output | Digital | [TBD] V | [TBD] mA | To trigger circuit |
| Camera B trigger out | Output | Digital | [TBD] V | [TBD] mA | Must be SAME pin type as A |
| Status LED | Output | Digital | [TBD] V | [TBD] mA | Current limit with resistor! |
| Battery voltage sense | Input | Analog | 0-[TBD] V | <1mA | Voltage divider to safe level |
| Water detect | Input | Digital/Analog | [TBD] V | <1mA | Sensitivity determines type |
| UART TX (debug) | Output | UART | [TBD] V | ~4mA | Optional for debugging |
| UART RX (debug) | Input | UART | [TBD] V | ~1mA | Optional for debugging |

### 5.3 Status LED Circuit

<!--
📚 LEARNING: LEDs (Light Emitting Diodes) need current-limiting resistors.
Without a resistor, an LED connected to a voltage supply will draw infinite current (briefly) 
until it burns out. The resistor limits current to a safe operating point.

LED basics:
- Forward voltage (Vf): Voltage drop across LED when conducting
  - Red: ~1.8-2.2V
  - Green: ~2.0-2.5V  
  - Blue: ~2.7-3.5V
  - White: ~2.7-3.5V (uses blue LED + phosphor)
- Forward current (If): Operating current - 20mA is "standard", 10mA is "low power"
- Luminous intensity increases with current (more current = brighter)

CALCULATING LED RESISTOR:
R = (Vsupply - Vf) / If

WORKED EXAMPLE:
Blue LED, 3.3V supply, want 10mA:
Vf ≈ 3.0V, If = 10mA
R = (3.3 - 3.0) / 0.010 = 0.3 / 0.010 = 30Ω → choose 33Ω (nearest standard)
Power: P = If² × R = (0.010)² × 33 = 0.0033W → 1/8W resistor fine

⚠️ NOTE: Blue/white LEDs and 3.3V MCU is a tight fit (barely enough headroom).
Consider green LEDs instead, which have lower Vf and work better with 3.3V logic.
Or use a dedicated LED driver IC for more flexibility.
-->

**Status LED Color:** [TBD]  
**Forward Voltage (Vf):** [TBD] V  
**Operating Current (If):** [TBD] mA  
**Supply Voltage:** [TBD] V  
**Required Resistor:** [TBD] Ω (calculate above)  
**Resistor Power Rating:** [TBD] W

### 5.4 Button Interface

<!--
📚 LEARNING: Mechanical buttons are imperfect - they "bounce" when pressed.
"Switch bounce" or "contact bounce" means a single press creates multiple transitions 
over 1-50ms as the metal contacts physically bounce before settling.

Without debouncing:
Press button → MCU sees 20 transitions in 50ms → fires camera 20 times!

Debouncing methods:
1. Hardware debounce: RC filter (capacitor + resistor) on button line
   - R = 10kΩ, C = 100nF → RC time constant = 1ms (filters bounce)
   - Simple, no software needed
   
2. Software debounce: Wait 50ms after first transition, check again
   - Common approach, requires firmware logic
   - See 06_Firmware_Architecture.md for implementation

3. Both: Belt-and-suspenders approach

For a shutter button, hardware debounce is recommended to keep firmware simple.

BUTTON CIRCUIT (active-low with pull-up):
Vcc ----[10kΩ]----+---- MCU GPIO input
                  |
                [100nF] (optional, hardware debounce)
                  |
              [BUTTON]
                  |
                 GND

When button not pressed: GPIO reads HIGH (Vcc via resistor)
When button pressed: GPIO reads LOW (button connects to GND)
MCU looks for LOW to detect press
-->

**Trigger Button Type:** [TBD - momentary, latching?]  
**Debounce Method:** [TBD - hardware, software, or both]  
**Pull-up Resistor:** [TBD] kΩ  
**Debounce Capacitor:** [TBD] nF (if hardware debounce)

---

## 6. Signal Routing and Integrity

<!--
📚 LEARNING: "Signal integrity" is the science of ensuring signals travel from 
point A to point B without degradation that causes errors.

For this system, the main signal integrity concerns are:
1. Trigger signal propagation (must be simultaneous to both cameras)
2. Battery voltage noise (switching regulators create noise on power rails)
3. Electromagnetic interference (EMI) between circuits
4. Ground loops (shared ground paths creating unexpected current flows)
-->

### 6.1 Wire Length Matching for Trigger Signals

<!--
📚 LEARNING: Signals travel at approximately the speed of light through wire.
For copper wire: ~2 × 10⁸ m/s (66% of light speed, the "velocity factor")

Propagation delay = wire length / velocity
For 1 meter of wire: delay = 1m / (2 × 10⁸ m/s) = 5 nanoseconds (0.000005 ms)

For camera A wire = 0.5m and camera B wire = 1.0m:
Delay difference = (0.5m delay) = 2.5 ns

This is COMPLETELY negligible compared to our sync requirements (which are in ms range!)
So wire length matching is NOT required for our application.

However, for future reference: at higher frequencies (>100 MHz), wire length matching
becomes critical for proper signal integrity. This is why PCB traces for RF and 
high-speed digital are carefully controlled in length.
-->

**Wire length matching required:** NO (signal delay << sync budget)  
**Cable routing constraint:** Keep trigger cables away from switching regulators (EMI)

### 6.2 Power Supply Noise

<!--
📚 LEARNING: Switching regulators create electrical noise at their switching frequency.
This noise appears on power supply rails and can cause:
- ADC reading errors (bad battery level measurement)
- Logic glitches in sensitive circuits
- Camera power supply noise (may cause imaging artifacts)

Filtering techniques:
1. Output capacitors on regulator: Already included in regulator design
2. Ferrite bead: Small inductor that attenuates high-frequency noise
3. LC filter: Inductor + capacitor, more effective than capacitor alone
4. Physical separation: Noisy circuits far from sensitive ones

For this system:
- Camera power: Add ferrite bead in series, 100μF + 10μF + 100nF bypass caps
- MCU power: LDO regulator (inherently quieter than switching), 10μF + 100nF bypass
- Analog (ADC): Separate from digital, add RC filter on analog inputs

BYPASS CAPACITOR SELECTION:
Large capacitors (100μF electrolytic): Filters low-frequency noise and transients
Medium capacitors (10μF ceramic): Filters medium-frequency noise
Small capacitors (100nF ceramic): Filters high-frequency noise (switching noise)
Place ALL THREE near each IC's power pin (as close as possible on PCB!)
-->

**Camera power filtering:** [TBD] μF + [TBD] μF + [TBD] nF bypass caps  
**MCU power filtering:** [TBD] μF + [TBD] nF bypass caps  
**ADC input filtering:** [TBD] RC filter (R=[TBD]Ω, C=[TBD]nF)

### 6.3 Grounding Strategy

<!--
📚 LEARNING: Ground is the return path for all electrical current.
Poor grounding is one of the most common causes of interference and noise in electronics.

"Star grounding": All subsystem grounds connect to a single point
- Prevents "ground loops" where shared wire carries mixed return currents
- Each subsystem's return current follows its own dedicated path

"Ground loop": Multiple ground connections creating a loop
- Loop acts as an antenna, picking up magnetic fields (EMI)
- Can cause 50/60Hz hum (in audio systems) or noise in sensitive measurements

For our system:
- Main PCB ground plane: Connected to battery negative
- Camera grounds: Connected to PCB ground via cable shield or dedicated wire
- MCU and trigger circuits: On same ground plane
- If using optocoupler isolation: Camera ground and PCB ground INTENTIONALLY SEPARATED

Physical ground implementation:
- On PCB: Use a ground plane (solid copper pour on one layer) - reduces resistance and EMI
- Wire connections: Use separate ground wire (don't rely on housing/frame as ground path!)
- Shielded cable: Signal wires inside metal braid connected to ground (shields EMI)
-->

**Grounding topology:** [TBD - star, isolated, combined?]  
**PCB ground plane:** [TBD - yes/no depending on PCB vs breadboard choice]  
**Camera ground isolation:** [TBD - if optocoupler used, cameras float from PCB GND]

---

## 7. Connector Selection

<!--
📚 LEARNING: For underwater electronics, connectors are CRITICAL.
Every connector is a potential leak point. Each penetration through the housing wall
requires careful design to maintain waterproof integrity.

Connector selection criteria for underwater:
1. Waterproof rating (IP68 or specific depth rating)
2. Mating cycles (how many times you'll plug/unplug)
3. Saltwater compatibility (materials that resist corrosion)
4. Current and voltage rating
5. Signal integrity (for high-frequency signals)
6. Cost and availability
7. Size (fits through housing wall)
-->

### 7.1 External Connectors (Housing Penetrators)

<!--
📚 LEARNING: "Penetrators" are connectors that pass through the housing wall.
Each one must be sealed to maintain waterproof integrity.

Types of underwater connectors:

POTTED CABLE ENTRY (simplest):
- Cable passes through hole in housing, potted with epoxy
- Permanently bonded = no disconnection
- Suitable for: Battery charge cable (if not using internal charging)
- Risk: If cable fails, must repot (messy)

BULKHEAD CONNECTORS (more flexible):
- Two-part: Bulkhead (screws into housing) + mating plug
- Can disconnect and reconnect
- Popular options:
  a) SubConn: High-quality, expensive ($100-500+/connector), rated to 600m+
  b) IMPULSE: Similar to SubConn, industry standard
  c) Blue Robotics Penetrators: DIY-friendly, $5-15/penetrator, rated to 400m
  d) Generic M16/M12 IP68 connectors: Low cost, vary in quality, 1-50m rated

CONSIDERATIONS FOR THIS PROJECT:
- Blue Robotics penetrators are popular in DIY ROV community (well-documented)
- For signals (trigger, data): 2-8 pin bulkhead connectors
- For power: Higher-current rated connectors (handles charging current)
- Keep connector count MINIMUM (each is a leak risk)

💡 TIP: The Blue Robotics community (bluerobotics.com) has extensive documentation
on DIY underwater enclosures including connectors, O-rings, and pressure ratings.
Their forums are an excellent resource for your mechanical section too.
-->

**External Connector Plan:**

| Connector Purpose | Mating Cycles/Dive | Current | Pins | Selected Connector | Depth Rating |
|:-----------------|:------------------|:--------|:-----|:------------------|:-------------|
| Battery charging | ~1 per dive | [TBD] A | 2 | [TBD] | >[TBD] m |
| Strobe sync (L) | ~1 per dive | [TBD] mA | 2-3 | [TBD] | >[TBD] m |
| Strobe sync (R) | ~1 per dive | [TBD] mA | 2-3 | [TBD] | >[TBD] m |
| User trigger button | ~20 per dive | [TBD] mA | 2 | [TBD] | >[TBD] m |

### 7.2 Internal Connectors (Within Housing)

<!--
📚 LEARNING: Internal connectors don't need to be waterproof (they're inside the housing).
But they must be:
- Reliable (vibration-resistant if needed)
- Keyed (can't plug in wrong orientation)
- Appropriate for current and voltage
- Easy to disconnect for maintenance

Common internal connectors for DIY electronics:
- JST connectors: Small, polarized, various sizes (JST-PH, JST-XH, JST-SH)
  - Very common on hobby electronics, drones, RC
  - JST-PH 2.0: Up to 2A per pin, 2.0mm pitch (good for low-power signals)
  - JST-XH 2.5: Up to 3A per pin, 2.5mm pitch (good for battery connections)
- Molex KK: Higher current, 2.54mm pitch, latching
- XT30/XT60: High-current battery connectors (30A, 60A rated)
- Dupont/0.1" header: Very common, inexpensive, not keyed (easy to mis-connect!)

For camera connections (internal):
Use appropriate connector for camera's existing port (USB-C, micro-USB, proprietary)
DO NOT modify camera connectors - use original interface or approved accessories.
-->

**Internal Connector Plan:**

| Connection | Current | Connector Type | Notes |
|:-----------|:--------|:---------------|:------|
| Battery to PCB | [TBD] A | [TBD - XT30, XT60?] | High current, keyed |
| Camera L power | [TBD] A | [TBD] | Depends on camera power interface |
| Camera R power | [TBD] A | [TBD] | Same as Camera L |
| Camera L trigger | [TBD] mA | [TBD - JST-PH 2-pin?] | Signal only |
| Camera R trigger | [TBD] mA | [TBD] | Same as Camera L |
| MCU to distribution PCB | [TBD] mA | [TBD] | Multiple signals |

---

## 8. Safety Architecture

<!--
📚 LEARNING: This section summarizes all safety design elements in one place.
Safety-in-depth means multiple independent layers of protection.

For a lithium battery system in a sealed housing, the consequences of failure can be:
- Equipment loss ($$$)
- Environmental contamination (lithium + seawater reactions)
- Fire (inside housing = danger to diver!)
- Personal injury

Design philosophy: ASSUME failures will happen. Design so they're recoverable.
-->

### 8.1 Fault Tree Analysis

<!--
📚 LEARNING: A Fault Tree Analysis (FTA) starts with a bad outcome ("TOP event")
and works backwards to find what causes it. This identifies prevention opportunities.

Simple example:
TOP EVENT: "Battery fire underwater"
    ↓ OR gate (any one cause is sufficient)
CAUSE 1: "Overcharge" → PREVENTION: BMS + charger current limit + charge timer
CAUSE 2: "Short circuit" → PREVENTION: Main fuse + individual circuit fuses  
CAUSE 3: "Physical damage" → PREVENTION: Protective case around battery cells
CAUSE 4: "Water contact" → PREVENTION: Sealed housing + water detect + auto-shutdown

Industry standard: IEC 61025 (Fault Tree Analysis)
For your learning: Draw a simple tree with boxes and arrows.
-->

**Fault Tree for "Water Ingress to Electronics":**
```
TOP EVENT: Water contacts live electronics
    ├── Housing seal failure (O-ring fails)
    │   └── Prevention: Redundant O-rings, inspection before each dive
    ├── Connector failure
    │   └── Prevention: Appropriate depth-rated connectors, test after each connection
    └── Cable penetrator failure
        └── Prevention: Quality penetrators, potted correctly, inspect regularly
```

**Response to fault detection:**  
If water detected: [TBD - auto-shutdown sequence, audible/visual alarm?]

### 8.2 Electrical Safety Checklist

Before first power-on after each assembly:

- [ ] All fuses present and correct rating
- [ ] Battery polarity verified (double-check with multimeter!)
- [ ] No wiring short circuits (ohmmeter check before connecting battery)
- [ ] Regulator outputs within spec (measure with multimeter before connecting loads)
- [ ] BMS operational (check cell balance voltage)
- [ ] Water detector functional (test with drops of water on sensor)
- [ ] MCU operational (LED blink test)
- [ ] Camera triggers operational (dry test without water)

Before each dive:
- [ ] O-rings inspected (no cracks, clean, properly lubricated)
- [ ] Connectors properly mated and locked
- [ ] Depth rating check (planned dive depth < housing rating - 20% margin)
- [ ] Battery charged > 80%
- [ ] Housing pressurize test (if available: 1.5× max depth equivalent)

---

## 9. PCB Layout / Wiring Plan

<!--
📚 LEARNING: This section defines the physical implementation of your circuits.
Two approaches depending on your skill level and project phase:

BREADBOARD / PERFBOARD (Learning / Prototyping):
- Breadboard: Solderless connections, easy to change, not reliable for dive use
- Perfboard: Soldered connections on perf grid, permanent, basic
- Protoboard: Designed for specific circuits (Adafruit FeatherWing, etc.)
- Best for: Learning circuit building, testing before committing to PCB

CUSTOM PCB (Advanced / Production):
- Designed in CAD (KiCad is free and excellent!)
- Manufactured (JLCPCB, OSH Park, PCBWay: $5-30 for small boards)
- Cleanest implementation, most reliable
- Best for: Final build after design validated on breadboard
- Timeline: Design → Order → Receive: typically 2-4 weeks

RECOMMENDATION FOR THIS PROJECT:
Phase 1: Prototype on perfboard inside housing to validate design
Phase 2: Design PCB in KiCad once circuit is validated
Phase 3: Order and build PCB for final version

📚 LEARNING: KiCad is the professional-grade open-source EE CAD tool.
Resources to learn: KiCad documentation, "KiCad Like A Pro" (YouTube series by Peter Dalmaris)
Also excellent: "Phil's Lab" YouTube channel for PCB design tutorials.
-->

### 9.1 Implementation Approach

**Current Phase Implementation:** [TBD - breadboard test, perfboard prototype, PCB design?]  
**Target Final Implementation:** [TBD - custom PCB]  
**PCB CAD Tool (if PCB):** [TBD - recommend KiCad (free)]  
**PCB Manufacturer (if PCB):** [TBD - JLCPCB, OSH Park, PCBWay]

### 9.2 PCB Design Rules

<!--
📚 LEARNING: PCB design has a set of rules called "DRC" (Design Rule Check).
The manufacturer specifies minimum trace width, minimum clearance, minimum drill size.

Key rules for beginner PCB design:
- Trace width for power (>1A): At minimum 1.5mm, preferably 2-3mm
  (Use trace width calculator: search "PCB trace current carrying capacity")
- Trace width for signals (<100mA): 0.25mm minimum, 0.5mm is safer
- Clearance between traces: 0.2mm minimum (for up to 50V); more for high voltage
- Via size: 0.3mm drill, 0.6mm pad is a common standard
- Component silkscreen: Label everything! You'll thank yourself later.

Power wire sizing (external cables):
For wire OUTSIDE the PCB (cables between components):
  Current (A) → AWG (American Wire Gauge, lower number = thicker wire)
  1A: 28 AWG minimum, 26 AWG comfortable
  2A: 24 AWG minimum, 22 AWG comfortable  
  5A: 22 AWG minimum, 20 AWG comfortable
  10A: 18 AWG minimum, 16 AWG comfortable
  
Note: AWG is backwards! 30AWG is thin, 8AWG is thick.
Rule of thumb: Every 3 AWG ≈ doubles current capacity

For our system:
- Battery main cable: [TBD] AWG (based on total max current)
- Camera power cables: [TBD] AWG (based on camera current draw)
- Signal cables (trigger): [TBD] AWG (26-28 AWG fine for <100mA signals)
-->

**PCB Layers:** [TBD - 2-layer typical for learning projects, 4-layer if needed]  
**PCB Dimensions:** [TBD] mm × [TBD] mm (must fit inside housing)  
**Operating Environment:** Sealed housing, 0-30°C, pressure rated

**Critical Component Placement:**
- Battery as far from electronics as practical (thermal, safety)
- Switching regulators away from MCU and analog circuits (EMI)
- Decoupling capacitors adjacent to each IC (< 5mm)
- Fuses at top of power tree (before each branch point)
- Connectors at edge of board for cable routing

### 9.3 Wire Gauge Selection

| Circuit | Max Current | Selected AWG | Notes |
|:--------|:-----------|:-------------|:------|
| Battery main | [TBD] A | [TBD] AWG | Sized for fuse |
| Camera L power | [TBD] A | [TBD] AWG | |
| Camera R power | [TBD] A | [TBD] AWG | |
| Trigger signal | [TBD] mA | 26 AWG | Signal only, thin wire OK |
| Status LED | [TBD] mA | 26 AWG | |
| Water detect | [TBD] mA | 26 AWG | |

---

## 10. Interface Specifications

<!--
📚 LEARNING: Document the electrical interface to every other subsystem.
These become the "contract" between you-as-EE and you-as-firmware-engineer.
-->

### 10.1 Electrical ↔ Camera Interface

**Reference ICD:** `02_System_Architecture.md` ICD-[TBD]

| Signal | Direction | Voltage | Current | Connector | Timing |
|:-------|:----------|:--------|:--------|:----------|:-------|
| Camera L power | EE→Camera | [TBD] V | [TBD] A max | [TBD] | Always-on during dive |
| Camera R power | EE→Camera | [TBD] V | [TBD] A max | [TBD] | Always-on during dive |
| Camera L trigger | EE→Camera | [TBD] V | [TBD] mA | [TBD] | Pulse width [TBD] ms |
| Camera R trigger | EE→Camera | [TBD] V | [TBD] mA | [TBD] | Simultaneous with L ±[TBD]ms |

### 10.2 Electrical ↔ Firmware Interface

**Reference ICD:** `02_System_Architecture.md` ICD-[TBD]

| Signal | Direction | MCU Pin Type | Voltage | Notes |
|:-------|:----------|:------------|:--------|:------|
| Trigger output A | FW→EE | GPIO Output | [TBD] V | Timer-controlled for accuracy |
| Trigger output B | FW→EE | GPIO Output | [TBD] V | Same timer as A |
| Shutter button | EE→FW | GPIO Input (pull-up) | [TBD] V | Active LOW |
| Battery voltage | EE→FW | ADC Input | 0-[TBD] V | Voltage divided from battery |
| Water detect | EE→FW | GPIO Input | [TBD] V | Active when wet |
| Status LED | FW→EE | GPIO Output | [TBD] V | High = LED on |

---

## 11. Validation Plan

| Test ID | Test Name | Requirement | Method | Pass Criteria |
|:--------|:----------|:------------|:-------|:--------------|
| TC-EE-001 | Power Budget Validation | REQ-PWR-001 | Measure current draw at full load, calculate runtime | Runtime ≥ [TBD] min |
| TC-EE-002 | Trigger Sync Accuracy | REQ-ELEC-001 | Oscilloscope: measure trigger delay difference | < [TBD] ms |
| TC-EE-003 | Battery Capacity at Temperature | REQ-PWR-004 | Discharge test at 10°C | Capacity ≥ [TBD] Wh |
| TC-EE-004 | Voltage Regulation | REQ-ELEC-002 | Measure rails under load | Within ±5% of nominal |
| TC-EE-005 | Fuse Protection | Safety | Short circuit test on each circuit | Fuse blows, no damage |
| TC-EE-006 | Water Detection | Safety | Drop water on sensor | MCU detects within [TBD] ms |
| TC-EE-007 | EMI/Noise on Camera Power | N/A | Oscilloscope ripple measurement | Ripple < [TBD] mVpp |
| TC-EE-008 | Depth Pressure Test (Electrical) | REQ-MECH-* | Pressure test with electronics powered | No failures at 1.5× max depth |
| TC-EE-009 | Charging System | Safety | Full charge cycle with BMS monitoring | Cells balance, charge terminates correctly |

---

## 12. Bill of Materials

<!--
💡 TIP: Keep the BOM updated as you finalize design decisions.
Use DigiKey, Mouser, or LCSC for sourcing. Check availability!
A component that's out of stock for 16 weeks is not a viable component.
-->

| Item # | Description | Manufacturer | Part Number | Qty | Unit Cost | Total | Source | Notes |
|:-------|:------------|:-------------|:------------|:----|:----------|:------|:-------|:------|
| E-001 | Battery pack | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | ADR-007 |
| E-002 | BMS (if separate) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | |
| E-003 | Buck converter (camera) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | |
| E-004 | LDO regulator (MCU) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | |
| E-005 | Microcontroller | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | ADR-003 |
| E-006 | Optocoupler A | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | Matched pair! |
| E-007 | Optocoupler B | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | Same lot as E-006 |
| E-008 | Fuse (main) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | [TBD] A rating |
| E-009 | Fuse (camera circuits) | [TBD] | [TBD] | 2 | $[TBD] | $[TBD] | [TBD] | |
| E-010 | Shutter button | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | Panel mount |
| E-011 | Status LED | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | Panel mount |
| E-012 | PCB or perfboard | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | |
| E-013 | Bulkhead connectors | [TBD] | [TBD] | [TBD] | $[TBD] | $[TBD] | [TBD] | External penetrators |
| E-014 | Internal connectors (JST etc.) | Various | Various | [TBD] | $[TBD] | $[TBD] | [TBD] | Assortment kit |
| E-015 | Wire (hookup) | [TBD] | [TBD] | 1 spool | $[TBD] | $[TBD] | [TBD] | Assorted AWG |
| E-016 | Resistors (assortment) | Various | Kit | 1 | $[TBD] | $[TBD] | DigiKey | |
| E-017 | Capacitors (assortment) | Various | Kit | 1 | $[TBD] | $[TBD] | DigiKey | |
| E-018 | Water detection sensor | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | |
| | | | | | **Subtotal:** | **$[TBD]** | | |

---

## 13. Open Questions

| Q# | Question | Priority | Research Method | Target Resolution |
|:---|:---------|:---------|:----------------|:-----------------|
| Q-EE-001 | What is the camera's trigger input voltage and current spec? | Critical | Camera manual, community research | During ADR-001 |
| Q-EE-002 | Is the trigger input isolated from camera ground? | Critical | Camera teardown info, community | During ADR-001 |
| Q-EE-003 | What is the actual battery draw of selected camera? | High | Measure empirically with selected camera | After ADR-001 |
| Q-EE-004 | Does selected MCU have sufficient hardware timer outputs for accurate sync? | High | Datasheet review | During ADR-003 |
| Q-EE-005 | Can BMS support operation in Puget Sound temperatures (8-12°C)? | Medium | BMS datasheet, cold-weather testing | After ADR-007 |
| Q-EE-006 | What optocoupler propagation delay spec is needed? | Medium | Sync budget calculation Section 5 of 03_Camera | After ADR-001, ADR-004 |
| Q-EE-007 | What PCB dimensions fit inside selected housing? | Low | Depends on mechanical design | After ADR-005 |

---

## 14. Next Steps

**Immediate (before filling this document):**
- [ ] Resolve Q-001 (sync accuracy requirement) in requirements doc
- [ ] Research camera trigger specifications (Q-EE-001, Q-EE-002)
- [ ] Estimate power draw from camera datasheets/forums
- [ ] Complete ADR-003 (MCU selection)
- [ ] Complete ADR-004 (Trigger mechanism)
- [ ] Complete ADR-007 (Battery architecture)

**After ADRs complete:**
- [ ] Return to fill in Section 2 (Power Architecture) with real numbers
- [ ] Complete power budget (Section 3) with measured/calculated values
- [ ] Design trigger circuit (Section 4) with specific components
- [ ] Create schematic in KiCad (start with this tutorial: search "KiCad beginner tutorial")
- [ ] Run TC-EE-001 through TC-EE-004 on breadboard prototype

**Learning Resources:**
- [ ] Read "Make: Electronics" Chapters 1-5 (breadboard, resistors, capacitors, transistors)
- [ ] Watch "EEVblog" YouTube (Dave Jones): Power supply design series
- [ ] Watch "Phil's Lab" YouTube: PCB design tutorial series
- [ ] Review "Contextual Electronics" course (Chris Gammell): Practical EE for hobbyists
- [ ] Read ADC application notes from chosen MCU manufacturer (how to measure battery voltage)

---

## Revision History

| Version | Date | Author | Changes |
|:--------|:-----|:-------|:--------|
| 0.1 | 2026-02-12 | [Your Name] | Initial template created |
| | | | |

---

*Document cross-references: `01_Requirements.md` | `02_System_Architecture.md` | `03_Camera_Architecture.md` | `05_Mechanical_Design.md` | `06_Firmware_Architecture.md` | `docs/decision_log/`*
