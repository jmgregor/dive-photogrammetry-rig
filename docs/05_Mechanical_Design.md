# Mechanical Design Document

<!--
📚 LEARNING NOTES - WHAT IS A MECHANICAL DESIGN DOCUMENT?

This document defines the physical design of the photogrammetry rig.
It answers: "How do we build something that survives underwater, holds cameras 
precisely, and can be assembled/disassembled by a diver?"

Who writes this: Mechanical Engineer (your spatial/fabrication hat!)
Who reads this:
- Electrical engineer (needs cable penetrator locations, housing dimensions)
- Firmware engineer (doesn't care much, but needs to know buttons/controls)
- YOU as the diver (this becomes your assembly and maintenance guide)

Industry context:
Underwater housings are governed by pressure physics. Every design decision has 
real consequences - a failed O-ring at 30m can destroy $1000+ of cameras instantly.
Professional underwater housings (Nauticam, Ikelite, Aquatica) spend enormous 
engineering effort on seal reliability. We'll learn their principles.

This is the most "physical" of all the engineering disciplines. Unlike firmware
or software, mechanical mistakes have immediate, expensive, and sometimes dangerous
consequences. Respect the physics here.

Key learning areas for you:
1. Pressure physics (Pascal's Law, hydrostatic pressure)
2. O-ring sealing design (Parker O-Ring Handbook is the bible)
3. Buoyancy and trim (Archimedes' Principle applied to your rig)
4. Material selection for saltwater environments
5. Fabrication tolerances (why dimensions matter)
6. Ergonomics for diver use (gloves, cold hands, limited visibility)
-->

**Document Status:** [Not Started / Draft / In Review / Approved]  
**Version:** 0.1  
**Last Updated:** 2026-02-13  
**Owner:** [Your Name] - Mechanical Engineer  
**Phase:** 0 - Project Definition

---

## ⚠️ PREREQUISITES BEFORE FILLING THIS DOCUMENT

<!--
📚 LEARNING: Mechanical design depends on ALL other subsystems being defined first.
You can't design the housing until you know what goes inside it.
The mechanical engineer is often the last to start but has the hardest integration job.
-->

- [ ] `01_Requirements.md` completed (depth rating, size, weight requirements defined)
- [ ] `02_System_Architecture.md` reviewed (understand all components requiring housing)
- [ ] `03_Camera_Architecture.md` reviewed (know camera dimensions, lens port requirements)
- [ ] `04_Electrical_Design.md` reviewed (know PCB size, connector types, cable runs)
- [ ] ADR-001: Camera Selection completed (physical dimensions known)
- [ ] ADR-003: Microcontroller Selection completed (PCB size known)
- [ ] ADR-005: Housing Material completed (3D print vs CNC vs commercial)
- [ ] ADR-006: Port Design completed (flat vs dome port for each camera)
- [ ] ADR-007: Battery Architecture completed (battery dimensions and weight known)
- [ ] Depth rating requirement confirmed (drives wall thickness and seal design)

**Until these are complete, treat all dimensions and material specs as [TBD] placeholders.**

---

## Document Purpose

This document defines the complete mechanical design for the Underwater Photogrammetry Rig, including:
- Housing design concept and structural analysis
- Waterproofing and pressure sealing strategy
- Optical port design (interface between lens and water)
- Buoyancy and weight distribution
- Material selection and corrosion resistance
- Fabrication specifications and tolerances
- Assembly and disassembly procedures
- Ergonomics for diver operation

**Related Documents:**
- `01_Requirements.md` - Mechanical requirements (REQ-MECH-*, REQ-ENV-*)
- `02_System_Architecture.md` - System integration and interfaces
- `03_Camera_Architecture.md` - Optical port requirements, camera dimensions
- `04_Electrical_Design.md` - Cable penetrators, PCB mounting, connector locations
- `08_Operations_Manual.md` - How to actually use this thing
- `docs/decision_log/ADR-005_Housing_Material.md` - Material decision
- `docs/decision_log/ADR-006_Port_Design.md` - Optical port decision

---

## Table of Contents

1. [Requirements Summary](#1-requirements-summary)
2. [Pressure Environment Analysis](#2-pressure-environment-analysis)
3. [Housing Design Concept](#3-housing-design-concept)
4. [Waterproofing Strategy](#4-waterproofing-strategy)
5. [Optical Port Design](#5-optical-port-design)
6. [Buoyancy and Weight Analysis](#6-buoyancy-and-weight-analysis)
7. [Material Selection](#7-material-selection)
8. [Structural Analysis](#8-structural-analysis)
9. [Fabrication Specifications](#9-fabrication-specifications)
10. [Assembly Procedures](#10-assembly-procedures)
11. [Interface Specifications](#11-interface-specifications)
12. [Validation Plan](#12-validation-plan)
13. [Bill of Materials](#13-bill-of-materials)
14. [Open Questions](#14-open-questions)
15. [Next Steps](#15-next-steps)

---

## 1. Requirements Summary

<!--
📚 LEARNING: Mechanical requirements come from multiple sources:
1. Direct mechanical requirements (size, weight, depth rating)
2. Derived requirements from other subsystems (camera dimensions, PCB size)
3. Environmental requirements (temperature, pressure, corrosion)
4. Operational requirements (how a diver actually uses this)

The mechanical engineer has to synthesize ALL of these into a single physical design.
This is why mechanical is often the hardest engineering discipline to get right.
-->

### 1.1 Driving Mechanical Requirements

Pull from `01_Requirements.md` - REQ-MECH-* and REQ-ENV-* series:

| Req ID | Requirement | Design Implication | Notes |
|:-------|:------------|:-------------------|:------|
| REQ-MECH-001 | [TBD - Max depth rating] | Drives wall thickness, seal design | 40m max? |
| REQ-MECH-002 | [TBD - Max overall size] | Constrains housing envelope | Backplate mount? |
| REQ-MECH-003 | [TBD - Max weight in air] | Battery and material choice | Travel consideration |
| REQ-MECH-004 | [TBD - Buoyancy target] | Ballast/float design | Neutral? Slightly positive? |
| REQ-MECH-005 | [TBD - Camera baseline range] | Determines rig width | Stereo geometry req |
| REQ-MECH-006 | [TBD - Single-hand operable] | Controls placement, shape | Gloved hand access |
| REQ-ENV-001 | [TBD - Saltwater rated] | Material selection | Corrosion resistance |
| REQ-ENV-002 | [TBD - Temperature range] | O-ring compound selection | PNW water: ~8-15°C |

<!--
💡 TIP: Pacific Northwest diving context:
- Water temp: 8-15°C year-round (cold!)
- Visibility: 3-15m (varies by site, season)
- Typical dive depths: 5-30m (40m max for recreational)
- Surge: significant at many sites
- Nitrox common at 20-30m dives

Cold water affects:
- O-ring flexibility (some compounds stiffen in cold)
- Diver dexterity (thick gloves)
- Battery capacity (lithium cells lose ~20% at cold temps)
- Your patience with fiddly O-ring grooves!
-->

### 1.2 Derived Requirements from Other Subsystems

<!--
📚 LEARNING: "Derived requirements" are constraints imposed by other design choices.
You don't choose these - they're forced on you by other decisions.
Document them here so nothing gets forgotten during design.
-->

**From Camera Architecture (03_Camera_Architecture.md):**
- Camera envelope: [TBD after ADR-001] × [TBD] × [TBD] mm per camera
- Lens port clear aperture needed: [TBD] mm diameter
- Stereo baseline: [TBD] mm center-to-center
- Camera mounting interface: [TBD - cold shoe? custom bracket?]
- Camera access requirement: [TBD - must housing open to access cameras?]

**From Electrical Design (04_Electrical_Design.md):**
- PCB envelope: [TBD after ADR-003] mm
- Battery dimensions: [TBD after ADR-007]
- Number of cable penetrators needed: [TBD] (strobes, tether, charging)
- Connector types requiring ports: [TBD]
- Heat dissipation requirement: [TBD] W

**From Operations (08_Operations_Manual.md - when created):**
- O-ring must be inspectable pre-dive without tools: [TBD - confirm this requirement]
- Assembly time at dive site < [TBD] minutes: [TBD]
- Operable with 5mm neoprene gloves: [Yes/TBD]

---

## 2. Pressure Environment Analysis

<!--
📚 LEARNING: THIS IS THE MOST IMPORTANT SECTION FOR SAFETY.
Understanding pressure is fundamental to underwater housing design.
Get this wrong and you flood your cameras. Get it very wrong and the housing implodes.

Pascal's Law: Pressure is transmitted equally in all directions through a fluid.
At depth D meters of seawater, absolute pressure = 1 atm + (D × 0.1 atm/m)

Practical values:
- 10m = 2 atm absolute = 1 atm gauge (100 kPa gauge)
- 20m = 3 atm absolute = 2 atm gauge
- 30m = 4 atm absolute = 3 atm gauge
- 40m = 5 atm absolute = 4 atm gauge (400 kPa gauge)

For reference: 4 atm gauge = ~58 PSI gauge pressure

This pressure acts on EVERY surface of your housing. Design must account for:
1. Compressive stress on housing walls and end caps
2. O-ring squeeze changing with pressure
3. Acrylic port deflection under load
4. Trapped air spaces creating pressure differentials
-->

### 2.1 Operating Pressure Range

**Maximum operating depth:** [TBD] m  
**Maximum operating pressure:** [TBD] atm gauge / [TBD] kPa gauge  
**Design pressure (include safety factor):** [TBD] × [TBD safety factor] = [TBD] kPa

<!--
💡 TIP: Use a safety factor of 1.5-2× for design pressure.
So if max operating depth is 40m (400 kPa gauge), design to 600-800 kPa.
This accounts for surge, accidental excursions, and manufacturing variability.

Professional housings (Nauticam, etc.) are typically rated to 100m even when
marketed for 40m recreational diving. That's a 2.5× safety factor.
-->

### 2.2 Pressure Effects on Design

**Wall thickness requirement:**
```
For cylindrical housing:
t = (P × r) / (S × E)
where:
  t = wall thickness (mm)
  P = design pressure (MPa)
  r = inner radius (mm)
  S = allowable stress (MPa) = material yield strength / safety factor
  E = joint efficiency (weld quality, 0.6-1.0)

For flat end caps:
t = D × sqrt(0.31 × P / S)
where D = diameter (mm)

[TBD - calculate once material and dimensions are selected]
```

<!--
⚠️ COMMON MISTAKE: Skipping the structural calculation and just making walls "thick enough."
Even for a simple PVC tube housing, do the math. It takes 5 minutes and tells you 
whether 5mm walls are fine or whether you need 12mm.

📚 LEARNING: For 3D printed parts, yield strength varies significantly by:
- Print orientation (layer lines are weak in tension perpendicular to layers)
- Infill percentage (20% infill ≠ 20% of solid strength - it's much less)
- Material (PETG vs ABS vs ASA - all behave differently under sustained load)
- Temperature (printed parts creep under sustained load at elevated temps)

PETG at 40m sustained load for 60 minutes is very different from 
PETG pulling test at room temperature for 30 seconds.

References:
- CNC Kitchen (YouTube) - extensive 3D print mechanical testing
- Markforged white papers on printed part strength
- Parker O-Ring Handbook - Chapter on plastic housing design
-->

**Internal air pressure management:**
- Housing will be pressurized to [TBD] (ambient? slight positive? vacuum test?)
- Internal pressure before closing: [TBD] — consider moisture and pressure equalization

<!--
💡 TIP: Many DIY underwater housings use a "sniff test" - close the housing at surface,
then listen/feel for air escaping before entering water. This only detects gross leaks.
More reliable: vacuum test to 0.5 atm, hold for 5 minutes, verify no pressure rise.
Blue Robotics sells a simple vacuum test pump for exactly this purpose.
Document your leak test procedure in 12_Validation_Plan and 08_Operations_Manual.
-->

---

## 3. Housing Design Concept

<!--
📚 LEARNING: Housing design approaches span a wide range of cost vs. capability.
Before designing details, choose your fundamental architecture.
This is ADR-005 territory - document your decision there, summarize here.

Major approaches:
1. Commercial housing (buy existing housing for your cameras)
   + Professionally engineered, proven, immediate
   - Expensive ($500-2000+), fixed design, may not fit custom rig geometry

2. Modified commercial housing (buy housing, add custom mounting)
   + Proven pressure sealing, customizable mounting
   - Still expensive, modification may compromise seal integrity

3. Custom PVC/Aluminum tube housing (build from components)
   + Low cost, well understood, easy to source
   - Heavy, limited form factor, requires machining end caps

4. Custom 3D printed housing (print main body, use proven o-ring hardware)
   + Maximum design freedom, rapid iteration, low per-unit cost
   - Unproven material long-term, print quality critical, requires careful testing

5. Hybrid approach (3D print structure, commercial O-ring hardware)
   + Best of both worlds if done carefully
   - Complex, requires understanding both domains

📚 LEARNING: Blue Robotics (bluerobotics.com) has excellent resources on DIY
underwater housing design. Their enclosures and penetrators are open-source 
hardware designed for exactly this kind of project. Study their designs.
-->

### 3.1 Selected Housing Approach

**ADR Reference:** `docs/decision_log/ADR-005_Housing_Material.md`  
**Selected Approach:** [TBD - complete ADR-005 first]  
**Decision Date:** [TBD]

### 3.2 Overall Housing Architecture

<!--
📚 LEARNING: Describe how the overall housing assembly works conceptually.
Think through:
- How do cameras mount? Fixed or adjustable baseline?
- How does the housing open for camera access?
- Where does the battery go?
- Where does the electronics board go?
- How are ports positioned for strobes/tether?
-->

**Assembly concept:**
[TBD - describe overall concept: tube-style? clamshell? monolithic with access port?]

**Camera mounting approach:**
[TBD - cameras inside single housing? individual small housings on bar?]

<!--
💡 TIP: Two fundamentally different architectural approaches:

Approach A: Single housing containing both cameras
- Pros: single O-ring seal, cameras always aligned, simpler electronics
- Cons: large housing hard to print/machine, camera access requires full opening

Approach B: Two individual camera pods on adjustable rail
- Pros: each housing is small/simple, adjustable baseline, modular
- Cons: two sets of O-rings to maintain, inter-pod wiring needed

Commercial photogrammetry rigs (like Seapix, Photosub) often use Approach B
for flexibility. Consider which approach matches your requirements.
-->

**Rail/frame approach:**
[TBD - aluminum rail? carbon fiber? 3D printed frame? commercial modular system?]

### 3.3 Conceptual Layout Drawing

<!--
💡 TIP: Before doing any CAD, sketch your concept by hand.
A 5-minute pencil sketch showing:
- Camera positions
- Housing envelope
- Handle position
- Port locations
- Balance point

...saves hours of CAD rework. Scan/photo it and insert it here.
Professional engineers sketch first, CAD second - always.

Use a placeholder sketch or ASCII art for now:
-->

```
[TBD - Insert concept sketch or ASCII layout here]

Example ASCII layout concept:
                    
  [STROBE]  [CAM1]  [CAM2]  [STROBE]
     |         |      |        |
  [PORT]   [PORT]  [PORT]  [PORT]
     |_________|______|________|
                 |
             [HANDLE]
                 |
          [BATTERY/ELEC]
```

---

## 4. Waterproofing Strategy

<!--
📚 LEARNING: THE MOST CRITICAL SECTION OF THIS DOCUMENT.

Waterproofing is not one thing - it's a system of multiple redundant barriers.
Professional underwater housing design follows this hierarchy:

1. PRIMARY SEAL: O-ring groove design and O-ring selection
2. SECONDARY SEAL: Face seal backup (some designs)
3. PENETRATION SEALS: Cable penetrators for each wire entering housing
4. TESTING: Verify seal integrity before every dive
5. MAINTENANCE: Regular O-ring inspection, cleaning, lubrication

The O-Ring Handbook by Parker (available free at parker.com) is THE reference.
Download it. Read Chapters 2 and 4 at minimum before designing O-ring grooves.
-->

### 4.1 O-Ring Sealing Design

<!--
📚 LEARNING: O-ring design is more complex than "find a groove and put an O-ring in it."
Key parameters that must be engineered:

CRUSH (squeeze): How much the O-ring is compressed when the joint closes
- For face seals: 15-25% crush is typical
- For bore seals: 10-20% crush is typical
- Too little: leaks. Too much: O-ring extrudes, damages itself

GLAND DIMENSIONS: The groove geometry holding the O-ring
- Groove width: 1.3-1.5× O-ring cross-section diameter
- Groove depth: calculated from desired crush
- Corner radii: must prevent O-ring damage

STRETCH: How much the O-ring is stretched to fit the groove
- For bore seals: 1-3% stretch is ideal
- Too much stretch thins the cross-section, reducing effective crush
- Too little: O-ring won't seat properly

COMPOUND: The O-ring material
- Buna-N (NBR): Standard, good for freshwater, adequate for saltwater
- EPDM: Better UV/ozone resistance, NOT for petroleum
- Viton (FKM): Best chemical resistance, expensive, slightly less flexible in cold
- Silicone: Very flexible, poor mechanical properties, NOT for compression seals

For Pacific Northwest diving (cold, saltwater):
- Buna-N is commonly used and works well
- Viton provides better cold-weather flexibility if budget allows
- Silicone is NOT appropriate for face seals (use only for static seals)
-->

**O-ring standard:** [TBD - will follow Parker O-Ring Handbook]

**Main housing seal:**
- Seal type: [TBD - face seal or bore seal?]
- O-ring size: [TBD - depends on housing diameter]
- O-ring cross-section (CS): [TBD] mm
- O-ring ID: [TBD] mm
- Desired crush: [TBD]% → [TBD] mm compression
- Groove width: [TBD] mm (= 1.4 × CS)
- Groove depth: [TBD] mm (= CS - compression)
- O-ring material: [TBD - Buna-N or Viton]
- Lubrication: [TBD - Silicone grease (Molykote 111 or equivalent)]

<!--
⚠️ COMMON MISTAKE: Using petroleum-based lubricants on Buna-N O-rings.
Petroleum swells Buna-N, ruining the seal geometry. Always use silicone grease.
Molykote 111 (Dow Corning) is the industry standard for underwater O-rings.
A tiny amount is correct - visible excess grease is too much (traps debris).
-->

**Camera access seal(s):**
- [TBD - same or different O-ring design depending on access method]

### 4.2 Cable Penetrators

<!--
📚 LEARNING: Every wire entering the housing is a potential leak path.
"Cable penetrators" seal around cables passing through housing walls.

Types of cable penetrators:
1. Potted penetrators: Cable epoxy-potted in a threaded fitting
   + Very reliable, permanent seal
   - Cable cannot be replaced without destroying penetrator

2. Compression penetrators: Mechanical o-ring seal around cable
   + Cable replaceable, reusable
   - Requires correct cable diameter, can loosen over time
   - Blue Robotics makes excellent versions of this

3. Wet-mate connectors: Connector pairs that can connect while submerged
   + Allows disconnecting/connecting underwater
   - Expensive, complex, many failure modes

For a learning project:
- Blue Robotics M10 penetrators are recommended starting point
- Open-source design, well documented, proven
- Designed for 100m+ depth
- ~$5-10 per penetrator
-->

**External connections required:**
| Connection | Cable Type | Penetrator Type | Notes |
|:-----------|:-----------|:----------------|:------|
| Strobe left | [TBD] | [TBD] | Sync signal + power? |
| Strobe right | [TBD] | [TBD] | Sync signal + power? |
| External tether | [TBD] | [TBD] | Optional - surface comms? |
| Charging port | [TBD] | [TBD] | Charge without opening? |
| [TBD] | [TBD] | [TBD] | [TBD] |

**Total penetrators required:** [TBD]

<!--
💡 TIP: Minimize cable penetrators. Every penetrator is a potential leak.
Consider: can you charge via USB-C with a sealed port?
Can strobe sync be optical (no cable needed)?
The fewer holes you drill in your housing, the more reliable it will be.
-->

### 4.3 Seal Testing Protocol

<!--
📚 LEARNING: NEVER enter water with an untested seal.
Design your testing protocol before you build the housing.

Testing levels:
1. Dry fit test: O-ring seated correctly? Groove dimensions correct?
2. Pressure test (vacuum): Evacuate to 0.5 atm, hold 5 minutes, check for rise
3. Shallow water test (bathtub/pool): Test at 1m depth, inspect for moisture
4. Incremental depth test: First dive at 5m, check for moisture, then deeper
5. Full depth test: Maximum rated depth, full dive duration

"Inspect for moisture" means:
- Silica gel desiccant inside housing: check color change after dive
- Paper towel inside: check for dampness after dive
- Moisture indicator sticker (inexpensive, definitive)

DOCUMENT YOUR TESTING in your validation plan (Section 12) and dive log.
-->

Testing protocol reference: See `09_Test_Plan.md` TC-MECH-001 through TC-MECH-010

---

## 5. Optical Port Design

<!--
📚 LEARNING: The optical port is where physics gets interesting.
The lens must look through:
  [Air in housing] → [Port glass/acrylic] → [Water]

This air-glass-water stack creates optical aberrations that must be managed:
1. Refraction at the port surface (water has n≈1.33, air n=1.0)
2. Chromatic aberration (different wavelengths refract differently)
3. Field of view reduction (apparent FOV shrinks underwater due to refraction)
4. Virtual image shift (objects appear ~25% closer than they are)

Port types and their tradeoffs:

FLAT PORT:
- Simple, cheap, easy to make
- Creates significant barrel distortion and chromatic aberration at edges
- Best for macro/close-up work with short focal lengths
- For photogrammetry: acceptable if calibrated underwater (see 03_Camera_Architecture)
- Recommended for: focal lengths > 35mm equivalent, close subjects

DOME PORT:
- Curved glass centered on the lens nodal point
- Corrects refraction aberrations (glass/water interface = no refraction at normal incidence)
- Much better edge sharpness and FOV
- More expensive and complex to manufacture
- Required for: wide angle lenses, precise measurements, distant subjects
- For stereo photogrammetry: dome port strongly preferred for metric accuracy

💡 TIP: For photogrammetry, flat ports can work but require:
- Underwater calibration (calibrate in water, not air)
- Recalibration if water temp changes significantly (index of refraction varies with temp)
- Avoiding wide-angle lenses

Dome ports are the professional choice for metric photogrammetry.
Reference: Shortis & Harvey (2006) "The design and calibration of underwater cameras"
-->

### 5.1 Port Type Selection

**ADR Reference:** `docs/decision_log/ADR-006_Port_Design.md`  
**Selected Port Type:** [TBD - complete ADR-006 first]

### 5.2 Port Specifications

**Port type:** [TBD - flat or dome]  
**Port material:** [TBD - glass or acrylic?]  
**Clear aperture diameter:** [TBD] mm (must exceed lens front element diameter + margin)  
**Port thickness:** [TBD] mm (structural requirement for depth rating)  
**Port radius (if dome):** [TBD] mm (= distance from port surface to lens nodal point)

<!--
📚 LEARNING: Port material comparison:

ACRYLIC (PMMA):
- Pros: Easy to machine/print, cheap, adequate optical quality for photogrammetry
- Cons: Scratches easily, lower refractive index than glass, hazes over time
- Refractive index: ~1.49
- Use for: Prototypes, budget builds, flat ports where optical quality less critical

GLASS (Borosilicate):
- Pros: Scratch resistant, stable optical properties, better surface quality
- Cons: Heavy, fragile, hard to custom fabricate, expensive
- Refractive index: ~1.52
- Use for: Dome ports, final builds, professional quality

For your first prototype: acrylic flat ports are fine to get started.
Plan to upgrade to glass dome ports for the final build.
-->

### 5.3 Port Attachment Design

<!--
📚 LEARNING: The port must attach to the housing AND seal against water pressure.
The optical port O-ring is a critical seal - failure means immediate flooding.

Port attachment methods:
1. Threaded retainer ring: Port glass/acrylic captured in threaded aluminum ring
   + Standard in commercial housings, well understood
   - Requires machining or commercial parts

2. Press fit: Port pressed into housing bore
   + Simple, no separate parts
   - Difficult to get consistent seal, port removal can disturb seal

3. O-ring captured in recess: Port seated on O-ring, held by screws or retainer
   + Most DIY-friendly, easy to service
   - Must design gland correctly (O-ring handbook!)
-->

**Port attachment method:** [TBD]  
**Port O-ring:** [TBD - size and compound]  
**Port retention:** [TBD - screws? retainer ring? other?]

---

## 6. Buoyancy and Weight Analysis

<!--
📚 LEARNING: ARCHIMEDES' PRINCIPLE APPLIED TO UNDERWATER RIGS

Archimedes' Principle: A submerged object experiences an upward buoyant force 
equal to the weight of water displaced.

F_buoyancy = ρ_water × V_displaced × g
where:
  ρ_water = 1025 kg/m³ (seawater)
  V_displaced = total volume of rig (m³)
  g = 9.81 m/s²

Net force = F_buoyancy - W_gravity (weight of rig in air)

Positive = rig floats up (positive buoyancy)
Negative = rig sinks (negative buoyancy)
Zero = rig is neutrally buoyant

For a photogrammetry rig, you want SLIGHTLY POSITIVE buoyancy:
- If dropped accidentally, rig floats up (recoverable)
- Easy to control with one hand while swimming
- Returns to surface if you let go during photo ops

Professional dive camera rigs target +0.1 to +0.5 N positive buoyancy.
Just barely positive - not so positive it fights you.

HOW TO ACHIEVE NEUTRAL/POSITIVE BUOYANCY:
- Add syntactic foam floats (commercially available)
- Use hollow aluminum floats
- Hollow sections in 3D printed design (air-filled)
- External foam attached to frame

HOW TO ADD WEIGHT (if too positive):
- Steel ballast plates
- Brass ballast weights
- Lead weights (diver weights)
- Batteries positioned low

TRIM (rotational balance):
Beyond overall buoyancy, you want the rig to float level - not nose-up or nose-down.
Calculate center of buoyancy and center of gravity separately.
They should be vertically aligned, with buoyancy center ABOVE gravity center for stability.
-->

### 6.1 Component Weight Inventory

<!--
📚 LEARNING: Build this table as you make component selections.
Weigh everything BEFORE assembly if possible. Don't estimate what you can measure.

Weight in air vs weight in water:
Effective underwater weight = Weight_in_air - Buoyancy_force_of_component
= Weight_in_air - (Volume × 1025 × 9.81)

For a solid aluminum block: still sinks (Al is 2700 kg/m³, much denser than water)
For a hollow housing filled with air: floats (average density < 1025 kg/m³)
-->

| Component | Weight in Air (g) | Volume (cm³) | Buoyancy (g) | Net UW Weight (g) |
|:----------|:-----------------:|:------------:|:------------:|:-----------------:|
| Housing body | [TBD] | [TBD] | [TBD] | [TBD] |
| End caps (×2) | [TBD] | [TBD] | [TBD] | [TBD] |
| Camera left | [TBD] | [TBD] | [TBD] | [TBD] |
| Camera right | [TBD] | [TBD] | [TBD] | [TBD] |
| Optical ports (×2) | [TBD] | [TBD] | [TBD] | [TBD] |
| Battery | [TBD] | [TBD] | [TBD] | [TBD] |
| Electronics PCB | [TBD] | [TBD] | [TBD] | [TBD] |
| Frame/rail | [TBD] | [TBD] | [TBD] | [TBD] |
| Handle | [TBD] | [TBD] | [TBD] | [TBD] |
| Fasteners | [TBD] | [TBD] | [TBD] | [TBD] |
| Cables/connectors | [TBD] | [TBD] | [TBD] | [TBD] |
| **TOTAL** | **[TBD]** | **[TBD]** | **[TBD]** | **[TBD]** |

**Trapped air volume (inside housing):** [TBD] cm³  
**Air buoyancy contribution:** [TBD] g (positive)

**Total net buoyancy:** [TBD] g  
**Target:** +100 to +500 g positive  
**Adjustment required:** [TBD] g of foam / ballast

### 6.2 Center of Gravity and Center of Buoyancy

<!--
📚 LEARNING: For stable buoyancy, the center of buoyancy (CB) should be 
directly above the center of gravity (CG) when the rig is in its operating orientation.

This is the same principle as a ship's hull stability.
If CB is not above CG, the rig will rotate to a new equilibrium position.

Calculate CG using moment equations:
CG_x = Σ(mass_i × x_i) / Σ(mass_i)
CG_y = Σ(mass_i × y_i) / Σ(mass_i)

Where x_i, y_i are position of each component's centroid from a reference point.

Then calculate CB similarly, using volumes instead of masses.
Use CAD software to help with this once you have a design.
-->

**Estimated CG location:** [TBD - calculate once CAD model exists]  
**Estimated CB location:** [TBD - calculate once CAD model exists]  
**Stability margin (CB above CG):** [TBD] mm (positive = stable)

---

## 7. Material Selection

<!--
📚 LEARNING: Material selection for underwater housings involves:
1. Structural requirements (strength under pressure)
2. Corrosion resistance (saltwater is very aggressive)
3. Machinability/printability (how do you fabricate it?)
4. Weight/density (affects buoyancy calculation)
5. Cost (budget constraint)
6. Repairability (can you fix it in the field?)

SALTWATER CORROSION HIERARCHY (best to worst):
- Titanium: Almost immune to saltwater, expensive, hard to machine
- Grade 5 Aluminum (6061, 7075): Excellent with proper anodizing, machinable, common
- Grade 2/5 Titanium fasteners: Use for all underwater fasteners if budget allows
- 316 Stainless Steel: Good corrosion resistance, heavy, affordable
- HDPE/UHMWPE plastic: Excellent, slippery, commonly used for end caps
- PETG/ASA 3D printed: Acceptable with careful sealing, test thoroughly
- 304 Stainless: Less corrosion resistant than 316, use only for non-immersed parts
- Carbon Steel: AVOID - rusts immediately in saltwater
- Brass: Acceptable for fittings, avoid in contact with aluminum (galvanic corrosion!)
- Zinc: AVOID - zinc anodes are used as sacrificial metal for a reason

GALVANIC CORROSION:
Different metals in electrical contact + saltwater = galvanic couple = corrosion.
Always use:
- Isolation bushings between dissimilar metals
- Dielectric grease on fasteners between different metals
- Same metal family for housing body and hardware, OR
- Ti/316SS fasteners which are galvanically noble enough to use with aluminum
-->

### 7.1 Housing Body Material

**ADR Reference:** `docs/decision_log/ADR-005_Housing_Material.md`  
**Selected material:** [TBD]  
**Justification:** [TBD - summarize ADR-005 decision]

### 7.2 Fastener Material

<!--
⚠️ CRITICAL: Fasteners are the most common source of galvanic corrosion failure.
NEVER use standard hardware store stainless steel screws in saltwater housings.
Hardware store "stainless" is usually 18-8 (304) which pits in saltwater quickly.

Use: 316 stainless steel or Grade 5 titanium for all underwater fasteners.
Titanium preferred for aluminum housings (least galvanic potential difference).
Apply Tef-Gel or similar anti-seize compound to all stainless in aluminum.
-->

**Fastener specification:** [TBD - 316SS or Titanium, size TBD]  
**Anti-seize compound:** [TBD - Tef-Gel, Duralac, or equivalent]

### 7.3 Frame/Rail Material

**Selected material:** [TBD - aluminum extrusion? carbon fiber? other?]  
**Notes:** [TBD]

### 7.4 Optical Port Material

**Selected material:** [TBD - glass or acrylic]  
**Notes:** [TBD]

---

## 8. Structural Analysis

<!--
📚 LEARNING: Don't skip structural analysis just because it's "just a camera rig."
At 30m depth, your housing experiences ~300 kPa (44 PSI) external pressure.
On a 100mm diameter flat end cap, that's ~2,400 N (540 lbs) of force trying to crush it.

Required analyses:
1. Housing wall under hydrostatic pressure
2. End cap under hydrostatic pressure (usually the limiting factor)
3. Port attachment screws in tension
4. Mount points under hydrodynamic loads (surge, swimming speed)
5. Handle under diver load
-->

### 8.1 End Cap Analysis

**Formula:** t = D × sqrt(0.31 × P / S)  
where D = diameter, P = design pressure, S = allowable stress

**Calculation:**
```
D = [TBD] mm (housing inner diameter)
P = [TBD] MPa (design pressure = operating × safety factor)
S = [TBD] MPa (material allowable stress = yield / safety factor)

t_min = [TBD] mm
Design thickness: [TBD] mm (round up to standard stock)
```

### 8.2 Housing Wall Analysis

**Formula:** t = (P × r) / (S × E) [thin-wall cylinder]  
**Calculation:**
```
r = [TBD] mm (housing inner radius)
P = [TBD] MPa
S = [TBD] MPa
E = [TBD] (joint efficiency)

t_min = [TBD] mm
Design thickness: [TBD] mm
```

### 8.3 Handle Load Analysis

<!--
📚 LEARNING: Estimate the maximum force a diver could apply to the handle.
A strong diver can exert ~150N (33 lbs) of continuous force while swimming.
In surge, this could be much higher for brief moments.

Design handle mount for 3× expected max load = safety factor 3.
-->

**Maximum expected load:** [TBD] N  
**Handle mount design load:** [TBD] N (3× safety factor)  
**Handle material and size:** [TBD]  
**Mount fastener specification:** [TBD]

---

## 9. Fabrication Specifications

<!--
📚 LEARNING: A fabrication specification tells a machinist (or your 3D printer) 
exactly what you need. Vague specs lead to parts that don't fit or seal.

For 3D printed parts:
- Layer height affects surface finish (affects O-ring sealing surface!)
- Infill affects strength and weight
- Wall thickness affects structural integrity
- Orientation affects layer line direction relative to load

For machined parts:
- Tolerances (±0.1mm vs ±0.01mm have very different costs)
- Surface finish (Ra value - affects O-ring groove sealing)
- Thread specifications (standard or custom?)
-->

### 9.1 3D Printing Specifications (if applicable)

**Material:** [TBD]  
**Layer height:** [TBD] mm  
**Infill:** [TBD]%  
**Wall perimeters:** [TBD] (minimum 4 for structural/watertight areas)  
**O-ring groove surface finish:** [TBD] - must be smooth, sanded if printed  

<!--
💡 TIP: O-ring groove surfaces on 3D printed parts MUST be sanded to at least 
400-grit and ideally 800-1200 grit. Layer lines create leak paths through the O-ring.
Apply a thin coat of XTC-3D or similar epoxy coating to O-ring groove surfaces
on printed parts before use. Test the seal before trusting it underwater!
-->

### 9.2 Machining Specifications (if applicable)

**Material specification:** [TBD - alloy grade, temper]  
**O-ring groove dimensions:** [TBD - see Section 4.1]  
**O-ring groove surface finish:** Ra 0.8 µm or better (critical for sealing)  
**Overall housing dimensional tolerance:** ±[TBD] mm  
**Port seat perpendicularity:** [TBD] mm TIR  

### 9.3 Critical Dimensions

<!--
📚 LEARNING: "Critical dimensions" are those where errors cause assembly failure or leaks.
Flag these clearly in drawings so machinists/printers know to be careful.

Critical dimensions for underwater housing:
- O-ring groove width and depth (seal quality)
- Port mounting face perpendicularity (optical alignment, seal quality)
- Fastener hole positions (assembly)
- Camera mounting positions (stereo baseline accuracy)
-->

| Dimension | Nominal | Tolerance | Why Critical |
|:----------|:--------|:----------|:-------------|
| O-ring groove depth | [TBD] mm | ±0.05 mm | Controls O-ring crush |
| O-ring groove width | [TBD] mm | ±0.1 mm | O-ring retention |
| Stereo camera baseline | [TBD] mm | ±0.5 mm | Photogrammetry accuracy |
| Port aperture diameter | [TBD] mm | ±0.2 mm | Vignetting risk |
| Housing bore diameter | [TBD] mm | ±0.05 mm | O-ring fit |

---

## 10. Assembly Procedures

<!--
📚 LEARNING: Document assembly now, before you build.
Writing the assembly procedure forces you to think through:
- What order do things go together?
- What tools are needed at each step?
- What could go wrong? (add verification steps)
- Is anything impossible to do once other parts are installed?

This becomes the basis for Section 5 of the Operations Manual.
-->

### 10.1 Pre-Assembly Checklist

Before each assembly session:
- [ ] All O-rings inspected for cuts, flat spots, debris
- [ ] All O-ring grooves cleaned with IPA, lint-free cloth
- [ ] O-ring lubricant (Molykote 111) available
- [ ] All required tools present
- [ ] [TBD] - add items as you learn what's needed

### 10.2 Assembly Sequence

<!--
⚠️ IMPORTANT: Define the assembly sequence before you build.
Some assemblies are "one way" - you can only do steps in a specific order.
Getting it wrong means disassembly and starting over.
-->

**Step 1: [TBD - first assembly step]**
```
Action: [TBD]
Tools: [TBD]
Verify: [TBD]
```

**Step 2: Install O-ring(s)**
```
Action:
  1. Inspect O-ring for defects
  2. Clean O-ring groove with IPA, allow to dry
  3. Apply thin film of Molykote 111 to O-ring (not groove)
  4. Seat O-ring in groove - verify no twisting, fully seated
Verify: O-ring sits flush in groove with slight protrusion above groove face
Tools: Clean fingers (nitrile gloves optional), small pick tool for seating
```

**Step 3: [TBD - continue sequence]**

### 10.3 Leak Testing Procedure

<!--
📚 LEARNING: This is mandatory before ANY water entry.
Build the leak test into your workflow, not as an afterthought.
-->

**Vacuum test:**
```
1. Assemble housing completely (as for diving)
2. Connect vacuum pump to [TBD] port
3. Draw to [TBD] kPa vacuum (approximately 0.5 atm below ambient)
4. Close valve, disconnect pump
5. Hold for 5 minutes
6. Check gauge: pressure should not rise more than [TBD] kPa
7. If failed: identify leak source (soap solution on seams helps locate leaks)
8. Do NOT dive until leak test passes
```

**First water test:**
```
1. Place assembled housing in bathtub/bucket
2. Submerge to 0.5m for 5 minutes
3. Remove, open housing, inspect for moisture
4. Silica gel color change = moisture present = do not dive
5. Only after passing: proceed to open water
```

---

## 11. Interface Specifications

<!--
📚 LEARNING: The mechanical subsystem has interfaces to every other subsystem.
Define these interfaces clearly so nothing falls through the cracks.
These are mechanical ICDs (Interface Control Documents) - they complement the
electronic ICDs in 04_Electrical_Design.md and 02_System_Architecture.md.
-->

### 11.1 Camera ↔ Housing Interface

| Parameter | Specification | Notes |
|:----------|:-------------|:------|
| Camera mounting method | [TBD] | Cold shoe? Custom bracket? |
| Camera positional accuracy | ±[TBD] mm | Repeatability for calibration |
| Camera retention force | [TBD] N min | Must survive surge |
| Access method | [TBD] | How camera is removed |
| Lens-to-port distance | [TBD] mm | Optical design requirement |

### 11.2 Electrical ↔ Mechanical Interface

| Parameter | Specification | Notes |
|:----------|:-------------|:------|
| Number of cable penetrators | [TBD] | Count from Section 4.2 |
| Penetrator locations | [TBD] | Drawing TBD |
| PCB mounting pattern | [TBD] mm | 4× M[TBD] screws |
| Battery mounting | [TBD] | Position, retention method |
| Heat dissipation path | [TBD] | Does any component get hot? |

### 11.3 Human ↔ Rig Interface (Ergonomics)

<!--
📚 LEARNING: Ergonomics for diving equipment is often overlooked until you're 
underwater with cold hands in thick gloves trying to operate tiny buttons.
Design for GLOVED HANDS. Minimum control dimensions for 5mm neoprene:
- Button diameter: >15mm
- Button spacing: >20mm between buttons
- Latch mechanism: operable with single hand
- Handle grip diameter: 30-40mm (comfortable with glove)
-->

| Element | Specification | Notes |
|:--------|:-------------|:------|
| Handle grip diameter | [TBD] mm | Target 35mm |
| Handle length | [TBD] mm | Enough for gloved hand |
| Button diameter (if any) | [TBD] mm | Min 15mm |
| O-ring access | Tool-free | Must be inspectable pre-dive |
| Housing opening | [TBD] | Can diver open at surface? |

---

## 12. Validation Plan

<!--
📚 LEARNING: The validation plan defines HOW you'll prove the mechanical design works.
Write this NOW, before building, so you know what evidence to collect.

"Validation" = Does it meet requirements?
"Verification" = Did we build what we designed?

The goal is to have documented evidence for every mechanical requirement.
This is portfolio gold - shows you test rather than assume.
-->

### 12.1 Pressure/Waterproofing Tests

| Test Case | Requirement | Method | Pass Criteria | Notes |
|:---------|:------------|:-------|:--------------|:------|
| TC-MECH-001 | Depth rating | Vacuum test 0.5 atm, 5 min | No pressure rise | Before any water entry |
| TC-MECH-002 | Shallow water | Bathtub, 0.5m, 5 min | No moisture inside | Desiccant indicator |
| TC-MECH-003 | Rated depth | Open water, max rated depth | No moisture inside | Incremental depth approach |
| TC-MECH-004 | O-ring cycle | 20× open/close cycles | Seal intact after | Simulates use life |
| TC-MECH-005 | Cold water | [TBD]°C water, full depth | No moisture | Test PNW conditions |

### 12.2 Structural/Mechanical Tests

| Test Case | Requirement | Method | Pass Criteria | Notes |
|:---------|:------------|:-------|:--------------|:------|
| TC-MECH-010 | Camera retention | Apply [TBD] N to camera | Camera doesn't move | Simulate drop load |
| TC-MECH-011 | Buoyancy | Weigh in water | [TBD] g positive | Pool or bucket test |
| TC-MECH-012 | Trim | Submerge, release | Floats horizontal ±[TBD]° | |
| TC-MECH-013 | Handle strength | Apply [TBD] N to handle | No deformation | |
| TC-MECH-014 | Assembly time | Timed assembly at dive site | < [TBD] minutes | With gloves |

### 12.3 Optical Port Tests

| Test Case | Requirement | Method | Pass Criteria | Notes |
|:---------|:------------|:-------|:--------------|:------|
| TC-MECH-020 | Port clarity | Inspect visually | No scratches, bubbles in FOV | Before each dive |
| TC-MECH-021 | Stereo calibration stability | Calibrate, dive, recalibrate | Baseline unchanged ±[TBD] mm | After housing reassembly |

---

## 13. Bill of Materials

<!--
📚 LEARNING: The mechanical BOM is separate from the electrical BOM.
Track mechanical components here; combine into master BOM later.

Include:
- Every bought component (fasteners, O-rings, housings, extrusions)
- Every material (aluminum stock, PETG filament)
- Every consumable (O-ring lube, threadlocker, epoxy)

The "unit cost" × "quantity" tracking helps you monitor budget.
-->

| Item | Description | Supplier | Part # | Qty | Unit Cost | Total | Notes |
|:-----|:------------|:---------|:-------|:---:|:---------:|:-----:|:------|
| Housing body | [TBD] | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | |
| End caps | [TBD] | [TBD] | [TBD] | 2 | $[TBD] | $[TBD] | |
| Main O-ring | [TBD] compound, [TBD] size | [TBD] | [TBD] | 2 | $[TBD] | $[TBD] | ×2 = spare |
| Optical ports | [TBD] | [TBD] | [TBD] | 2 | $[TBD] | $[TBD] | |
| Cable penetrators | Blue Robotics M10 or equiv | [TBD] | [TBD] | [TBD] | $[TBD] | $[TBD] | |
| Frame/rail | [TBD] | [TBD] | [TBD] | [TBD] | $[TBD] | $[TBD] | |
| Handle | [TBD] | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | |
| Fasteners | 316SS or Ti M[TBD], assorted | [TBD] | [TBD] | [TBD] | $[TBD] | $[TBD] | |
| O-ring lubricant | Molykote 111 | McMaster | [TBD] | 1 | $[TBD] | $[TBD] | |
| Desiccant | Silica gel capsules | [TBD] | [TBD] | [TBD] | $[TBD] | $[TBD] | |
| Moisture indicator | Color-change sticker | [TBD] | [TBD] | [TBD] | $[TBD] | $[TBD] | |
| **Subtotal** | | | | | | **$[TBD]** | |

---

## 14. Open Questions

<!--
📚 LEARNING: Document every unanswered question.
Don't leave questions implicit - writing them down turns them into action items.
Each Q- here should eventually become a research task or ADR.
-->

| ID | Question | Impact | Research Method | Status |
|:---|:---------|:-------|:----------------|:-------|
| Q-MECH-001 | Can 3D printed housing achieve IP68 at rated depth? | Housing approach | Prototype + test | Open |
| Q-MECH-002 | What's the optimal O-ring compound for PNW water temp? | Seal reliability | Parker handbook + test | Open |
| Q-MECH-003 | What is the camera envelope for selected cameras? | Housing dimensions | Depends on ADR-001 | Blocked (ADR-001) |
| Q-MECH-004 | Flat or dome port for selected lens/camera? | Optical quality | Depends on ADR-002 | Blocked (ADR-002) |
| Q-MECH-005 | What baseline range is needed for target subjects? | Rig width | Photogrammetry research | Open |
| Q-MECH-006 | Should housing be one piece or two individual pods? | Architecture | Trade study | Open |
| Q-MECH-007 | What O-ring surface finish is achievable with 3D printing + sanding? | Seal reliability | Prototype test | Open |

---

## 15. Next Steps

<!--
📚 LEARNING: Next steps close the loop between documentation and action.
Be specific - vague next steps don't get done.
Each step should have a clear deliverable and dependency.
-->

### Before This Document Can Progress

1. **Complete ADR-001** (Camera Selection) → unlocks camera envelope dimensions
2. **Complete ADR-002** (Lens Selection) → unlocks port type decision (ADR-006)
3. **Complete ADR-005** (Housing Material) → unlocks fabrication section
4. **Complete ADR-006** (Port Design) → unlocks optical port section
5. **Read Parker O-Ring Handbook** (free at parker.com) → enables proper seal design

### Design Tasks (After ADRs Complete)

6. **Create concept sketch** → hand-drawn layout of overall assembly
7. **Build component weight spreadsheet** → populate Table 6.1
8. **Calculate buoyancy** → determine foam/ballast needs
9. **Design O-ring grooves** → using Parker handbook calculations
10. **Create first CAD model** → start with housing body only

### Prototype Tasks

11. **Print housing prototype** (no O-rings, no electronics) → validate fit/finish
12. **Test O-ring groove** → vacuum test seal design
13. **Bathtub test** → first wet test before any cameras go in
14. **Document learnings** → update this doc and ADRs

---

## Revision History

| Version | Date | Author | Changes |
|:--------|:-----|:-------|:--------|
| 0.1 | 2026-02-13 | [Your Name] | Initial template created |
| | | | |

---

<!--
📚 FINAL LEARNING NOTE:

Mechanical design is iterative. Your first housing won't be perfect.
Plan for:
- Version 1.0: Prove the seal concept works
- Version 1.1: Refine fit and finish based on testing
- Version 2.0: Final design incorporating everything learned

The engineers at Nauticam, Ikelite, and Aquatica have iterated their designs 
for decades. Your first attempt will teach you more than any manual.

Document EVERYTHING - especially failures. A flooded housing is expensive but 
it's also valuable data if you document what failed and why.

Welcome to mechanical engineering!
-->
