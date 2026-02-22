# Camera Architecture Document

<!--
📚 LEARNING NOTES - WHAT IS A CAMERA ARCHITECTURE DOCUMENT?

This document defines the imaging subsystem in detail. It answers:
"How does the camera system capture images that meet our photogrammetry requirements?"

It bridges:
- System Architecture (02_System_Architecture.md) - what the imaging subsystem must do
- Detailed implementation - specific camera models, lenses, calibration procedures

Who writes this: Camera Systems Engineer (your camera expert hat!)
Who reads this: 
- Electrical engineer (to design trigger circuits)
- Firmware engineer (to understand sync timing)
- Software engineer (to understand image format, metadata)
- Future-you doing calibration

This is YOUR strongest domain. Use this document to demonstrate deep expertise.

Industry context: In professional photogrammetry (Matterport, Leica, FARO), camera 
architecture documents are among the most technical in the entire design package.
They include radiometric calibration, MTF analysis, and thermal characterization.
For this learning project, we'll build the framework and fill in values after trade studies.
-->

**Document Status:** [Not Started / Draft / In Review / Approved]  
**Version:** 0.1  
**Last Updated:** 2026-02-12  
**Owner:** [Your Name] - Camera Systems Engineer  
**Phase:** 0 - Project Definition

---

## ⚠️ PREREQUISITES BEFORE FILLING THIS DOCUMENT

<!--
📚 LEARNING: Prerequisites prevent you from making architecture decisions in a vacuum.
Never fill in a subsystem document before these are done!
-->

- [ ] `01_Requirements.md` completed and approved (imaging requirements defined)
- [ ] `02_System_Architecture.md` Section 3 (subsystem descriptions) reviewed
- [ ] ADR-001: Camera Selection completed
- [ ] ADR-002: Lens Selection completed
- [ ] ADR-004: Trigger Mechanism completed (impacts sync analysis)
- [ ] Literature review on underwater refraction completed
- [ ] Photogrammetry accuracy requirements defined (REQ-IMG-*)

**Until these are complete, treat all values in this document as [TBD] placeholders.**

---

## Document Purpose

This document defines the complete camera architecture for the Underwater Photogrammetry Rig, including:
- Camera and lens selection rationale (after ADR-001, ADR-002)
- Optical design for stereo underwater imaging
- Synchronization timing requirements and analysis
- Camera calibration methodology (intrinsic and stereo)
- Underwater color science and image quality considerations
- Interface requirements to electrical and firmware subsystems

**Related Documents:**
- `01_Requirements.md` - Imaging requirements (REQ-IMG-*)
- `02_System_Architecture.md` - System context and interfaces
- `04_Electrical_Design.md` - Trigger circuit that drives camera sync
- `06_Firmware_Architecture.md` - Timing and trigger control firmware
- `07_Software_Pipeline.md` - Image processing pipeline
- `docs/decision_log/ADR-001_Camera_Selection.md` - Camera decision record
- `docs/decision_log/ADR-002_Lens_Selection.md` - Lens decision record

---

## Table of Contents

1. [Requirements Summary](#1-requirements-summary)
2. [Camera Selection](#2-camera-selection)
3. [Lens Architecture](#3-lens-architecture)
4. [Stereo Geometry Design](#4-stereo-geometry-design)
5. [Synchronization Architecture](#5-synchronization-architecture)
6. [Underwater Optical Physics](#6-underwater-optical-physics)
7. [Color Science and Image Quality](#7-color-science-and-image-quality)
8. [Camera Calibration Methodology](#8-camera-calibration-methodology)
9. [Interface Specifications](#9-interface-specifications)
10. [Validation Plan](#10-validation-plan)
11. [Bill of Materials](#11-bill-of-materials)
12. [Open Questions](#12-open-questions)
13. [Next Steps](#13-next-steps)

---

## 1. Requirements Summary

<!--
📚 LEARNING: Always trace architecture to requirements.
Pull the relevant requirements from 01_Requirements.md here.
This section proves your design is driven by documented needs, not gut feel.

Industry practice: Every major design choice should map to a "shall" requirement.
If you find yourself making a design choice that no requirement drives, either:
  a) You've missed a requirement - go add it!
  b) You're gold-plating - don't do it!
-->

### 1.1 Driving Imaging Requirements

Pull from `01_Requirements.md` - REQ-IMG-* series:

| Req ID | Requirement | Rationale | Notes |
|:-------|:------------|:----------|:------|
| REQ-IMG-001 | [TBD - Resolution requirement] | Drives sensor megapixel selection | Need from requirements doc |
| REQ-IMG-002 | [TBD - Frame rate requirement] | Impacts camera class selection | Burst vs continuous? |
| REQ-IMG-003 | [TBD - Dynamic range requirement] | Impacts sensor technology choice | RAW vs JPEG? |
| REQ-IMG-004 | [TBD - Low-light sensitivity] | Critical for turbid PNW water | ISO requirement? |
| REQ-IMG-005 | [TBD - Sync accuracy] | Stereo geometry quality | See Q-001 |
| REQ-IMG-006 | [TBD - Depth of field] | Subject distance range | f-stop requirement? |
| REQ-IMG-007 | [TBD - Overlap requirement] | Photogrammetry coverage | % overlap needed |
| REQ-IMG-008 | [TBD - Working distance] | Closest subject distance | Affects lens choice |

<!--
💡 TIP: "Driving requirements" are the ones that most constrain your design choices.
For example, if sync accuracy is ±1ms, that immediately rules out certain cameras.
Start with requirements that eliminate the most options - these define your design space.

⚠️ COMMON MISTAKE: Listing every requirement instead of just the ones that drive decisions.
Focus on requirements that have architectural impact.
-->

### 1.2 Requirements Conflicts and Trade-offs

<!--
📚 LEARNING: Sometimes requirements conflict with each other.
A good architect surfaces these conflicts explicitly rather than silently picking one.

Classic photogrammetry conflicts:
- High resolution vs small size vs cost
- Long baseline (better depth) vs compact rig
- High frame rate vs large sensor
- Low ISO noise vs small sensor

Document conflicts here so stakeholders (you!) can make informed trade-offs.
-->

| Conflict | Requirement A | Requirement B | Resolution Approach |
|:---------|:--------------|:--------------|:--------------------|
| [TBD] | REQ-IMG-00? | REQ-IMG-00? | Trade study needed |
| Size vs Quality | Compact housing | Large sensor | [TBD - define acceptable limits] |
| Cost vs Resolution | Budget constraint | Highest resolution | [TBD - define priority] |

---

## 2. Camera Selection

<!--
📚 LEARNING: This section documents WHY a specific camera was chosen.
The actual decision process is in ADR-001. This section summarizes the outcome 
and provides technical detail on how the selected camera meets requirements.

This section should be filled in AFTER completing ADR-001.
-->

### 2.1 Selected Camera Platform

<!--
⚠️ PREREQUISITE: Do not fill in until ADR-001 is complete!
Any camera mentioned here before ADR-001 is just an example, not a decision.
-->

**Selected Camera:** [TBD - Complete ADR-001 first]  
**ADR Reference:** `docs/decision_log/ADR-001_Camera_Selection.md`  
**Decision Date:** [TBD]

### 2.2 Camera Classes Considered

<!--
📚 LEARNING: Before selecting a camera, understand the taxonomy.
This section ensures you've considered the full solution space.

Camera classes for underwater photogrammetry:
-->

**Class 1: Action Cameras (e.g., GoPro, Insta360)**
- Pros: [TBD after research - start with: compact, self-contained, common for UW]
- Cons: [TBD after research - start with: limited sync options, fixed lens, rolling shutter]
- Sync method: [TBD - research available sync mechanisms]
- UW photogrammetry suitability: [TBD after trade study]

<!--
💡 TIP: Research sources for action camera sync capabilities:
- GoPro HyperSync documentation
- GitHub: OpenCam, Camsync projects
- r/gopro and r/scuba subreddits
- Academic papers using GoPros for photogrammetry
-->

**Class 2: Compact Cameras (e.g., Sony RX100, Canon G7X)**
- Pros: [TBD after research - start with: larger sensor, more control]
- Cons: [TBD after research - start with: larger housing, cost, limited sync]
- Sync method: [TBD - USB, GPIO, audio trigger?]
- UW photogrammetry suitability: [TBD after trade study]

**Class 3: Mirrorless/DSLR (e.g., Sony α series, Olympus TG)**
- Pros: [TBD after research - start with: best image quality, interchangeable lens]
- Cons: [TBD after research - start with: large, expensive, complex housing]
- Sync method: [TBD - hotshoe, PC sync, USB tethering?]
- UW photogrammetry suitability: [TBD after trade study]

**Class 4: Industrial/Machine Vision Cameras**
- Pros: [TBD after research - start with: hardware trigger, global shutter, precision sync]
- Cons: [TBD after research - start with: no built-in optics, raw format only, cost]
- Sync method: GPIO hardware trigger (nanosecond precision)
- UW photogrammetry suitability: [TBD after trade study]

<!--
📚 LEARNING: "Rolling Shutter" vs "Global Shutter" is critical for synchronized cameras!

Rolling shutter: Sensor reads out row by row (like a curtain)
- Problem: Moving subjects get distorted (lean in direction of motion)
- Problem: In stereo cameras, the two images capture DIFFERENT moments in time!
- Impact: If cameras are rolling-shutter and sync by timing only, there's still a 
  temporal mismatch across the sensor (top vs bottom of frame)

Global shutter: All pixels captured simultaneously
- Benefit: True simultaneous capture
- Benefit: No motion artifacts
- Cost: More expensive sensors, lower dynamic range in some implementations

For photogrammetry at depth (slow-moving subjects), rolling shutter may be acceptable.
For fish or fast subjects, global shutter is strongly preferred.

Research question: What is your expected subject motion during a capture sequence?
This determines whether rolling shutter is acceptable.

Academic reference: Search "rolling shutter stereo photogrammetry error analysis"
-->

### 2.3 Camera Specifications (Post-ADR)

<!--
Fill in after ADR-001 is complete. Leave as [TBD] until then.
-->

| Specification | Value | Requirement | Meets Req? |
|:--------------|:------|:------------|:-----------|
| Sensor resolution | [TBD] | REQ-IMG-001 | [TBD] |
| Sensor size | [TBD] | REQ-IMG-004 | [TBD] |
| Shutter type | [TBD - rolling/global] | REQ-IMG-005 | [TBD] |
| Max frame rate | [TBD] fps | REQ-IMG-002 | [TBD] |
| ISO range | [TBD] | REQ-IMG-004 | [TBD] |
| Sync input type | [TBD] | REQ-IMG-005 | [TBD] |
| Sync latency | [TBD] ms | REQ-IMG-005 | [TBD] |
| File format | [TBD - RAW/JPEG] | REQ-IMG-003 | [TBD] |
| Operating temp | [TBD] °C | [REQ-MECH-?] | [TBD] |
| Power consumption | [TBD] W | REQ-PWR-* | [TBD] |
| Interface | [TBD - USB/HDMI/GPIO] | N/A | Drives electrical design |

### 2.4 Sync Trigger Interface

<!--
📚 LEARNING: The sync interface between camera and trigger circuit is one of 
the most important (and often underspecified) parts of a stereo rig design.

You need to understand HOW your camera accepts an external trigger:
1. Hotshoe (flash sync): Standard on DSLRs/mirrorless, fires at flash sync speed
2. PC sync socket: Direct electrical contact, no standard voltage level
3. USB trigger: Software trigger (high latency, unreliable for sync!)
4. GPIO pin: Some cameras expose this for tethering
5. LANC port: Sony cameras, serial protocol
6. IR remote: Reliable but some latency

For stereo photogrammetry, the trigger method directly impacts your achievable 
sync accuracy. USB is typically ±100ms (useless!). Hardware GPIO is ±1ms or better.

⚠️ CRITICAL: Research your camera's sync mechanism BEFORE selecting it.
Some cameras look great on paper but have no hardware sync capability.
-->

**Trigger Method:** [TBD - depends on ADR-001]  
**Electrical Interface:** [TBD - voltage, current, active high/low?]  
**Trigger to Capture Latency:** [TBD] ms  
**Latency Variability (Jitter):** [TBD] ms  
**Reference:** [TBD - link to camera manual or community documentation]

---

## 3. Lens Architecture

<!--
📚 LEARNING: Underwater lens selection is more complex than in-air photography.
The lens must be evaluated for its underwater optical behavior, not just in-air specs.
-->

### 3.1 Selected Lens

**Selected Lens:** [TBD - Complete ADR-002 first]  
**ADR Reference:** `docs/decision_log/ADR-002_Lens_Selection.md`  
**Mount Compatibility:** [TBD - matches selected camera]

### 3.2 Lens Requirements for Photogrammetry

<!--
📚 LEARNING: Photogrammetry imposes specific lens requirements that differ from 
general photography. Understanding WHY helps you make better trade-offs.
-->

**Field of View Requirements**

For photogrammetry, wider is generally better for coverage, but creates more distortion.

```
Coverage at distance d:
FOV_horizontal = 2 × arctan(sensor_width / (2 × focal_length_equivalent))

Example calculation template:
Sensor width: [TBD] mm
Focal length: [TBD] mm
FOV: [TBD]°
At 1m distance, coverage: [TBD] m
At 2m distance, coverage: [TBD] m
```

<!--
💡 TIP: Fill in this calculation once you know your camera's sensor size and lens FOV.
The sensor crop factor matters! A 16mm lens on APS-C ≠ 16mm on full frame.

For underwater, also account for the "virtual focal length increase" due to refraction:
In-water apparent focal length ≈ in-air focal length × 1.33
(Water has refractive index ~1.33 vs air ~1.00)
This effectively narrows your field of view underwater.
See Section 6 for full underwater optics analysis.
-->

**Distortion Requirements**

Photogrammetry software can calibrate OUT lens distortion, but:
- Very high distortion (>10%) requires dense calibration targets
- Fisheye lenses require special calibration models
- Rectilinear (low-distortion) lenses are more forgiving

| Lens Type | Typical Distortion | Photogrammetry Suitability | Notes |
|:----------|:------------------|:--------------------------|:------|
| Rectilinear | <1-3% | Excellent | Easiest to calibrate |
| Moderate wide | 3-8% | Good | Standard calibration |
| Ultra-wide | 8-20% | Acceptable | Needs good calibration |
| Fisheye | 20-100%+ | Possible but complex | Special models needed |

**Selected lens distortion:** [TBD] %  
**Calibration model required:** [TBD - pinhole, fisheye, etc.]

### 3.3 Flat Port vs Dome Port Decision

<!--
📚 LEARNING: This is one of the most important optical decisions for underwater photography!

FLAT PORT:
- Simple glass or acrylic flat interface between air (in housing) and water
- Creates "virtual image" effect: subjects appear 25% closer and 33% larger than actual
- Causes significant color fringing (chromatic aberration) at wide angles
- Causes loss of corner sharpness due to field curvature
- Works well for: macro lenses, telephotos, anything >24mm equivalent
- Mathematical effect: apparent_distance = actual_distance × n_air/n_water = d × 0.75

DOME PORT:
- Curved port with center of curvature at the lens nodal point
- Eliminates the virtual image effect (subjects appear at actual distance)
- Much better corner sharpness and color fringing
- Creates a VIRTUAL OBJECT very close to lens (requires very close minimum focus)
- Works well for: wide angles, ultra-wide, fisheye
- More expensive, more complex alignment
- Mathematical effect: nearly eliminates refraction for on-axis rays

FOR PHOTOGRAMMETRY specifically:
Flat port introduces systematic scale distortion that varies with depth angle.
This is predictable and can be modeled, but adds complexity.
Dome port largely eliminates this effect.

However, dome ports have their own calibration challenges:
- The virtual close image means your lens must focus very close
- Slight misalignment causes asymmetric aberrations
- More expensive to source precisely

Decision should be documented in ADR-006 (Port Design).
-->

**Port Type Selected:** [TBD - Complete ADR-006 (Port Design)]  
**Port Diameter:** [TBD] mm  
**Port Material:** [TBD - glass, acrylic, polycarbonate]  
**Optical Glass Type (if glass port):** [TBD - N-BK7, fused silica?]

**Effect on Camera Calibration:**
- Flat port: Must calibrate with port installed (calibration includes refraction)
- Dome port: Calibrate with dome installed, model closely approximates in-air
- **→ Perform ALL calibrations with final port configuration installed**

---

## 4. Stereo Geometry Design

<!--
📚 LEARNING: Stereo photogrammetry geometry determines your depth accuracy.
This section is essentially applied computational geometry.

Key concepts:
- BASELINE: Distance between the two cameras
- CONVERGENCE ANGLE: Whether cameras point straight ahead or toe-in
- STEREO OVERLAP: The region visible to both cameras
- DEPTH RESOLUTION: How precisely you can measure distance to a point

The fundamental stereo geometry equation:
  depth_resolution ≈ (depth² × pixel_size) / (baseline × focal_length)

This means:
- Wider baseline → better depth resolution (but more dead zone between cameras)
- Longer focal length → better depth resolution (but narrower FOV)
- Closer to subject → better depth resolution (quadratic improvement!)

For underwater photogrammetry, baseline is typically 20-60cm for meter-scale subjects.
-->

### 4.1 Baseline Selection

**Design Baseline:** [TBD] mm

<!--
To select your baseline, use this design process:

1. Define target depth accuracy at your working distance:
   - Example: 1mm accuracy at 1m distance
   
2. Plug into formula:
   baseline_min = (depth² × pixel_size) / (depth_accuracy × focal_length)
   
   Where:
   - depth = working distance in mm
   - pixel_size = sensor pixel pitch in mm  
   - depth_accuracy = required accuracy in mm
   - focal_length = in mm
   
3. Check that baseline fits within housing constraints

4. Check that stereo overlap is adequate at minimum working distance

💡 TIP: Calculate baseline for both near and far ends of your working distance range.
The result is often a range, not a single value.

📐 WORKED EXAMPLE (fill in with your actual values):
Assume: depth = 1000mm, focal_length = 16mm, pixel_size = 0.004mm (4μm), accuracy target = 2mm
baseline_min = (1000² × 0.004) / (2 × 16) = 4,000,000 / 32 = 125mm

So for 2mm accuracy at 1m, you need at least 125mm baseline.
-->

**Baseline Calculation Worksheet:**

| Parameter | Symbol | Value | Units | Source |
|:----------|:-------|:------|:------|:-------|
| Working distance (near) | d_near | [TBD] | mm | REQ-IMG-008 |
| Working distance (far) | d_far | [TBD] | mm | REQ-IMG-008 |
| Depth accuracy target | σ_z | [TBD] | mm | REQ-IMG-001 |
| Sensor pixel pitch | p | [TBD] | mm | Camera spec sheet |
| Lens focal length | f | [TBD] | mm | ADR-002 |
| Minimum required baseline | B_min | [TBD] | mm | Calculated |
| Selected baseline | B | [TBD] | mm | Design choice |

### 4.2 Camera Orientation (Convergence vs Parallel)

<!--
📚 LEARNING: Two stereo configurations exist:

PARALLEL (toed-out): Both cameras point straight ahead
- Pros: Simple geometry, easy calibration model, no keystone distortion
- Pros: Consistent stereo overlap at all distances
- Cons: Smaller overlap zone close-up, no "looking at same point"
- Best for: Photogrammetry, mapping, scenes at varying distances
- Industry standard for: Stereo photography, 3D scanning

CONVERGING (toed-in): Cameras angled toward each other
- Pros: Cameras "look at" same scene center, better overlap for specific distance
- Cons: Asymmetric distortion, complex calibration (must include toe-in angle)
- Cons: Optimal only at design distance, degrades at other distances
- Best for: 3D cinema at fixed screen distance
- Industry standard for: Hollywood stereo cameras at specific viewing distance

FOR PHOTOGRAMMETRY: Parallel configuration is strongly recommended.
The math is simpler, calibration is more reliable, and you're not targeting a specific viewing distance.
-->

**Selected Configuration:** [TBD - Recommend: Parallel, justify if choosing convergent]  
**Convergence Angle:** [TBD - 0° if parallel]  
**Rationale:** [TBD]

### 4.3 Stereo Overlap Analysis

<!--
📚 LEARNING: Overlap is the region visible to BOTH cameras.
For photogrammetry, you need 100% overlap in the region you're scanning.

At minimum working distance, the overlap region shrinks.
At maximum working distance, overlap is maximum.
-->

**Overlap Calculation at Near Distance:**

```
Overlap width = sensor_width × (depth/focal_length) - baseline
(approximation valid for small angles)

At d_near = [TBD] m:
  Overlap = [TBD] m × ([TBD]/[TBD]) - [TBD] m = [TBD] m

At d_far = [TBD] m:
  Overlap = [TBD] m × ([TBD]/[TBD]) - [TBD] m = [TBD] m
```

**Dead zone (region between cameras with no overlap):**  
At minimum distance, stereo dead zone: [TBD] m  
**Design implication:** Minimum standoff distance is [TBD] m

---

## 5. Synchronization Architecture

<!--
📚 LEARNING: Synchronization is the most technically challenging part of a DIY stereo rig.
This section is critically important - poor sync = poor stereo = bad 3D models.

Why sync matters:
- If cameras capture at different times, moving subjects are in different positions
- Even stationary subjects: if the RIG moves between captures, left/right images are shifted
- This creates "ghosting" in the 3D reconstruction

How much sync error is acceptable?
- Depends on subject motion and rig motion
- Rule of thumb: sync error × typical velocity < 1 pixel displacement
- At 1m/s motion, 1ms error = 1mm displacement → 0.1% of a 1m subject
- At typical dive speeds (~0.5 m/s), 10ms error may be acceptable

SYNC ERROR BUDGET ANALYSIS:
Total sync error = trigger latency difference + jitter + rolling shutter offset
-->

### 5.1 Sync Error Budget

<!--
📚 LEARNING: An "error budget" allocates the total allowable error across contributors.
This is a standard systems engineering technique.

Process:
1. Define total allowable sync error (from requirements)
2. List error sources
3. Allocate budget to each source
4. Sum should be ≤ total allowable

For RSS (Root Sum Square) combination (for independent random errors):
  total_error = sqrt(error1² + error2² + error3²)

For worst-case (always add, never cancel):
  total_error = error1 + error2 + error3
-->

**Total Allowable Sync Error:** [TBD] ms  
**Requirement Source:** REQ-IMG-005 (Q-001 must be resolved first!)

| Error Source | Description | Budget Allocation | Notes |
|:-------------|:------------|:-----------------|:------|
| Trigger latency mismatch | Difference in trigger→capture delay between Camera A and B | [TBD] ms | Measure empirically |
| Trigger jitter | Cycle-to-cycle variation in trigger timing | [TBD] ms | Hardware trigger minimizes this |
| Rolling shutter skew | Row-to-row timing offset within one sensor | [TBD] ms | = image_height / frame_rate |
| Cable length mismatch | Signal propagation delay difference | ~0 ms | Use equal-length cables! |
| **Total RSS** | | **[TBD] ms** | Must be ≤ total allowable |

### 5.2 Synchronization Methods

<!--
📚 LEARNING: Summary of sync methods from least to most precise.

1. FREE-RUN (no sync): Each camera runs independently
   - Sync error: ±(1/2 frame period) = ±15ms at 30fps
   - Best case: ±500ms (if you press two buttons at once)
   - Verdict: UNACCEPTABLE for photogrammetry

2. SOFTWARE TRIGGER (USB/WiFi command):
   - You send command to both cameras simultaneously
   - Sync error: ±10-100ms (OS scheduling variability)
   - Verdict: Marginal, only for slow/stationary subjects

3. AUDIO TRIGGER (use camera's audio input as trigger):
   - Some cameras accept audio input as shutter trigger
   - Sync error: ±1-5ms (audio processing latency)
   - Verdict: Reasonable for some applications

4. HARDWARE GPIO TRIGGER:
   - Direct electrical signal to camera's hardware trigger input
   - Sync error: ±0.1-1ms (depends on camera implementation)
   - Verdict: Good for most photogrammetry applications

5. CAMERA-SPECIFIC SYNC (LANC, hotshoe, PC sync):
   - Depends on camera's specific synchronization capability
   - Sync error: Camera-dependent, can be very good
   - Verdict: Research your specific camera

6. GENLOCK / TIMECODE:
   - Professional video sync method
   - Sync error: ±1 pixel (sub-ms)
   - Verdict: Overkill for this application, very complex

Reference: Search "stereo camera synchronization accuracy survey" for academic treatment.
-->

**Selected Sync Method:** [TBD - after ADR-001 and ADR-004]  
**Expected Sync Accuracy:** [TBD] ms  
**Trigger Signal Type:** [TBD - voltage level, active high/low, pulse width]

### 5.3 Sync Verification Plan

<!--
📚 LEARNING: How do you VERIFY that your sync is actually within budget?

Common techniques:
1. Photograph a digital clock or strobe light at known frequency
2. Use an oscilloscope on the shutter sensors (electrical method)  
3. Photograph a pendulum or rotating object (visual motion reference)
4. Use a split LED: illuminates exactly when shutter is open

For verification, you need a reference signal with better temporal accuracy 
than your target sync error.
-->

**Verification Method:** [TBD]  
**Reference Accuracy Required:** [TBD] ms (must be 10x better than target)  
**Test Procedure Reference:** TC-CAM-001 (to be created in validation plan)

---

## 6. Underwater Optical Physics

<!--
📚 LEARNING: This section covers the physics that makes underwater photography 
fundamentally different from in-air photography. This is critical for photogrammetry
because it affects your calibration model and reconstruction accuracy.

As someone with camera engineering background, you'll appreciate the optical physics here.
-->

### 6.1 Refraction at the Air-Water Interface

<!--
📚 LEARNING: Snell's Law governs how light bends at the interface between media:

  n₁ × sin(θ₁) = n₂ × sin(θ₂)

Where:
  n₁ = refractive index of medium 1 (water ≈ 1.333)
  n₂ = refractive index of medium 2 (air ≈ 1.000, glass ≈ 1.5)
  θ₁, θ₂ = angles from normal to surface

The refractive index of seawater varies with:
- Temperature: Higher temp → lower n (by ~0.0001/°C)
- Salinity: Higher salt → higher n  
- Pressure: Higher pressure → higher n
- For Puget Sound: n ≈ 1.338-1.340 depending on conditions

This matters for photogrammetry because:
1. Your flat port (if used) refracts all off-axis rays
2. The refraction is angle-dependent → non-linear distortion
3. This distortion is DIFFERENT from regular lens distortion
4. Standard calibration models may not fully capture it

For flat ports: The additional apparent distortion can be modeled as a modified 
radial distortion in your camera calibration.

For dome ports: Designed to minimize refraction effects on-axis.
-->

**Housing Port Type:** [TBD - see Section 3.3 and ADR-006]  
**Water Refractive Index (n_water):** ~1.338 (Puget Sound, adjust for dive conditions)  
**Air Refractive Index (n_air):** 1.000  

**Effect on Apparent Focal Length (flat port):**  
```
n_eff = n_water / n_air = 1.338
Apparent focal length = actual focal length × n_eff ≈ actual × 1.338
Effective FOV = narrower by factor 1.338 vs in-air

Example: 16mm lens appears as [TBD] mm equivalent underwater
```

**Effect on Apparent Distance (flat port):**  
```
Apparent distance = actual distance × (n_air / n_water) = actual × 0.748
Object at 1.0m appears to be at 0.748m
Object at 1.5m appears to be at 1.12m
```

<!--
⚠️ CRITICAL FOR PHOTOGRAMMETRY:
The flat port distortion is radially symmetric for an ideal flat port perfectly 
perpendicular to the optical axis. But in practice:
- Port may not be perfectly perpendicular
- Port glass has its own thickness and flatness tolerance
- These create asymmetric distortion components

Recommendation: Always calibrate cameras WITH PORT INSTALLED, in water if possible.
Dry-land calibration with port installed is second-best.
Never calibrate in air without port for underwater photogrammetry!

Academic reference: "Photogrammetric calibration of underwater cameras" 
(search for Shortis, Harvey, or Menna papers on underwater camera calibration)
-->

### 6.2 Chromatic Dispersion Underwater (Flat Port)

<!--
📚 LEARNING: Water and glass both have wavelength-dependent refractive indices.
This means different colors bend different amounts at your flat port - 
this is called chromatic aberration or color fringing.

Effect on photogrammetry:
- Feature detection algorithms (SIFT, ORB, SURF) work on luminance, so some chromatic 
  aberration may not hurt feature matching much
- However, calibration points (corner detection on checkerboard) may show color fringing
  which can bias the calibration

Typical chromatic dispersion in water:
- n_red ≈ 1.331, n_green ≈ 1.335, n_blue ≈ 1.340 (approximate)
- This means blue light refracts more than red at the flat port

Mitigation strategies:
1. Use calibration in the same color channel consistently (green is often best)
2. Correct chromatic aberration in post-processing before calibration
3. Use dome port (reduces but doesn't eliminate dispersion)
4. Account for in the camera model (OpenCV supports chromatic aberration terms)
-->

**Chromatic Aberration Concern:** [TBD - assess after port type selected]  
**Mitigation Strategy:** [TBD]

### 6.3 Water Clarity and Scattering

<!--
📚 LEARNING: Pacific Northwest water (Puget Sound, Hood Canal) is characteristically:
- Often low visibility: 3-10m typical, can be less
- Plankton and particulate matter cause backscattering
- Green-blue tint from phytoplankton (chlorophyll absorption of red)

Impact on photogrammetry:
- BACKSCATTER from strobes reduces contrast (fix: move strobes off-axis)
- LOW CONTRAST reduces feature detection quality
- DEPTH-DEPENDENT COLOR SHIFT: red disappears first (absorbed in first few meters)

Your camera selection should account for:
- Good dynamic range (to handle contrast-reduced scenes)
- RAW capture (to enable custom white balance and color processing)
- Good high-ISO performance (low-scatter scenes with less strobe)

Your software pipeline must account for:
- White balance adjustment for water color
- Potentially Topaz/Lightroom underwater dehazing
- Histogram equalization or CLAHE for low-contrast images
-->

**Typical Puget Sound Visibility:** 3-10m (highly variable, site-dependent)  
**Primary Color Absorption:** Red (attenuated ~2-3m), orange (5-8m)  
**Backscatter Mitigation:** [TBD - strobe positioning, see lighting architecture]  
**Image Processing Required:** [TBD - see 07_Software_Pipeline.md]

---

## 7. Color Science and Image Quality

<!--
📚 LEARNING: "Color science" in this context means:
- How your camera captures color (sensor spectral response)
- How that color is encoded (RAW vs JPEG, color space)
- How underwater light changes the color distribution
- How to correct and normalize color for photogrammetry

For photogrammetry, color consistency matters because:
1. Texture maps must look realistic on 3D models
2. Color features are used in some matching algorithms
3. Consistent color across overlapping frames improves matching
-->

### 7.1 Color Space and Encoding

**Capture Format:** [TBD - RAW strongly recommended; justify if JPEG]  
**Color Space:** [TBD - sRGB, Adobe RGB, or sensor-native?]  
**Bit Depth:** [TBD - 8-bit, 12-bit, 14-bit RAW?]

<!--
💡 TIP: For photogrammetry, RAW capture is strongly preferred because:
1. More latitude for white balance correction (critical underwater)
2. Higher bit depth = better feature matching in low-contrast areas
3. No JPEG compression artifacts (which can confuse feature detectors)
4. Access to full sensor dynamic range

The trade-off is larger file sizes and more complex processing pipeline.
Research: How many MB per image for your selected camera in RAW?
Multiply by: 2 cameras × images per session × sessions per dive
Does this fit within your storage and processing requirements?
-->

### 7.2 Underwater White Balance Strategy

<!--
📚 LEARNING: Standard auto white balance FAILS underwater.
Water absorbs red light first, leaving images very blue/green.

Strategies:
1. Custom white balance card: Hold up a known grey card, set in-camera WB
   - Pro: Easy, automatic
   - Con: Changes with depth (different absorption at 5m vs 20m)

2. Fixed white balance preset: Use a preset (e.g., "cloudy" or specific Kelvin value)
   - Pro: Consistent across session
   - Con: May not be accurate

3. Shoot RAW, correct in post: Take reference shot of grey card, apply to all
   - Pro: Most flexible, can be depth-corrected
   - Con: More complex pipeline

4. Computational color restoration: algorithms like Sea-thru, Akkaynak-Treibitz model
   - Pro: Physics-based, depth-aware correction
   - Con: Complex, requires depth estimate (chicken-and-egg with photogrammetry)
   
For photogrammetry, strategy 3 (RAW + grey card) is typically best because 
color accuracy improves texture quality without impacting geometry reconstruction.
-->

**White Balance Strategy:** [TBD]  
**Reference Target:** [TBD - grey card, X-Rite ColorChecker Passport Underwater?]  
**In-Pipeline Implementation:** [TBD - see 07_Software_Pipeline.md]

### 7.3 Strobe/Lighting Architecture

<!--
📚 LEARNING: For underwater photogrammetry, lighting is as important as the camera.

Lighting determines:
- Exposure at depth (ambient light insufficient below 10-15m)
- Backscatter (key enemy of underwater photography)
- Color rendering (strobes restore the missing red spectrum)
- Shadows (which reveal texture and shape - important for photogrammetry)

Strobe placement for photogrammetry:
- Off-axis placement reduces backscatter
- Wide beam coverage needed for stereo camera FOV
- Must synchronize with both cameras (if electronic sync)
- Guide number must be adequate for your working distance and aperture

Alternatives to strobes:
- LED video lights: Continuous, easy to sync, but potentially less powerful
- No strobe (ambient only): Only viable in very shallow, clear water
- Single strobe: Creates asymmetric lighting between left/right cameras (bad for photogrammetry)
-->

**Lighting Type:** [TBD - strobe, LED video lights, ambient]  
**Number of Lights:** [TBD - minimum 2 for symmetric coverage]  
**Sync Method:** [TBD - optical slave, wired, proprietary]  
**ADR Reference:** [TBD - ADR-008? Lighting Architecture]

---

## 8. Camera Calibration Methodology

<!--
📚 LEARNING: Camera calibration is the process of determining the mathematical 
parameters that describe how your camera(s) project 3D world points onto 2D image pixels.

For photogrammetry, you need BOTH:
1. Intrinsic calibration: Each camera's internal parameters
2. Stereo (extrinsic) calibration: The geometric relationship between cameras

Without good calibration, your 3D models will be distorted, scaled incorrectly,
or fail to reconstruct at all.

This section documents your calibration process. It should be detailed enough 
that you (or anyone else) can reproduce the same calibration.
-->

### 8.1 Intrinsic Calibration

<!--
📚 LEARNING: INTRINSIC PARAMETERS describe camera geometry:

Principal parameters (OpenCV model):
- fx, fy: Focal length in pixels (x and y - may differ due to non-square pixels)
- cx, cy: Principal point (where optical axis hits sensor, in pixels)
- k1, k2, p1, p2, k3: Lens distortion coefficients
  - k1, k2, k3: Radial distortion (barrel/pincushion)
  - p1, p2: Tangential distortion (lens not perfectly aligned to sensor)

Extended models may add:
- k4, k5, k6: Additional radial terms (for severe fisheye)
- s1, s2, s3, s4: Thin prism distortion terms

For underwater flat port, you may also need:
- Additional terms to model interface refraction
- Or: Accept that standard model captures apparent optical behavior

Reference: OpenCV camera calibration tutorial (docs.opencv.org)
Reference: Caltech Camera Calibration Toolbox (Jean-Yves Bouguet)
-->

**Calibration Software:** [TBD - OpenCV, MATLAB Calibration Toolbox, Kalibr?]  
**Calibration Target:** [TBD - checkerboard size, ArUco board?]  
**Target Dimensions:** [TBD - square size, number of inner corners]  
**Number of Calibration Images:** [TBD - minimum 20, recommend 50+]  
**Image Coverage Requirements:** Corners of frame, multiple angles, multiple distances

**Calibration Procedure:**
1. [TBD - Step by step procedure to be defined after software selected]
2. Mount cameras in final configuration with port installed
3. Submerge in clear water (pool preferred over open water)
4. Capture images with checkerboard at varying positions/orientations
5. Process with calibration software
6. Evaluate reprojection error (target: < 0.5 pixels)
7. Document and store calibration files

**Acceptance Criteria:**  
- Mean reprojection error: < [TBD] pixels (suggest 0.3-0.5 px)  
- RMS reprojection error: < [TBD] pixels  
- Calibration validity checked with hold-out images

### 8.2 Stereo Calibration

<!--
📚 LEARNING: STEREO (EXTRINSIC) CALIBRATION finds the rigid transformation 
between Camera 1 coordinate frame and Camera 2 coordinate frame.

Parameters:
- R: 3×3 rotation matrix (or 3 Euler angles, or Rodrigues vector)
- t: 3×1 translation vector (baseline and any vertical/tilt offset)

This is done AFTER intrinsic calibration, using images captured SIMULTANEOUSLY 
by both cameras of the same calibration target.

Key considerations:
1. Intrinsic calibration must be stable/complete first
2. Simultaneous capture (both cameras must see the same target at the same time)
3. Calibration must be stable: if cameras shift in housing, recalibrate!
4. Stereo calibration is more sensitive to mechanical stability than intrinsic

Error indicators:
- Large rotation angles: Cameras are not mounted parallel (fixable in software)
- Large t_y or t_z: Cameras have vertical/depth offset (housing design issue)
- Large reprojection error: Bad intrinsics, loose mounting, or bad images

For underwater with flat port:
Both cameras go through flat port refraction, so calibrate entirely underwater.
In-air stereo calibration NOT valid for underwater use!
-->

**Stereo Calibration Software:** [TBD - likely same as intrinsic]  
**Baseline Distance (measured):** [TBD] mm ± [TBD] mm  
**Expected R matrix:** Approximately identity (parallel cameras)  
**Expected t vector:** [baseline, 0, 0] mm approximately  
**Simultaneous Capture Method:** [TBD - requires hardware sync working!]

**Stereo Calibration Procedure:**
1. Complete intrinsic calibration for each camera first
2. Mount cameras in final housing configuration
3. Use hardware sync to ensure simultaneous capture
4. Submerge in calibration environment (pool with good visibility)
5. Capture 30+ synchronized image pairs of calibration target
6. Process with stereo calibration software
7. Evaluate stereo reprojection error
8. Store calibration file (YAML or JSON format)

**Calibration File Format:** [TBD - define structure for software pipeline]  
**Calibration Storage Location:** [TBD - local, git repo?]  
**Recalibration Trigger:** Any time housing is disassembled or cameras are moved

### 8.3 Calibration Environment

<!--
📚 LEARNING: Where you calibrate matters!

Best: Pool with good visibility, controlled lighting, calibration target mounted on flat surface
Acceptable: Clear lake, calm conditions
Worst: Open ocean, poor visibility, strong currents

For PNW diving, pool calibration is strongly recommended because:
- Visibility is controlled
- No current/surge
- Can take time to get many good images
- Target can be mounted stably

Calibration target requirements:
- Rigid (no flex or warp)
- Waterproof
- Appropriate size for your working distance
- High contrast (white background, black squares or ArUco markers)

Target size rule of thumb:
Target should fill approximately 1/3 to 2/3 of frame at calibration distance
Too small → poor calibration, especially at corners
Too large → can't capture full target at near distances
-->

**Calibration Pool:** [TBD - identify a pool you can use]  
**Target Size:** [TBD - to be calculated based on FOV and working distance]  
**Target Material:** [TBD - waterproof board, aluminum, PVC?]  
**Target Pattern:** [TBD - checkerboard, ArUco, ChArUco?]

<!--
💡 TIP: ChArUco (combination of checkerboard and ArUco markers) is excellent for underwater:
- ArUco markers allow automatic identification of which square is which
- Works even with partial target visibility
- OpenCV has full support: cv2.aruco module
- Can be printed and laminated (though laminate may cause glare)

Consider printing on matte photo paper and mounting on rigid aluminum or PVC board.
-->

---

## 9. Interface Specifications

<!--
📚 LEARNING: Interface specifications define how this subsystem connects to others.
This section is the "camera side" of Interface Control Documents (ICDs).

For each interface, define:
- Physical: connector type, cable, mechanical dimensions
- Electrical: voltage, current, signal levels
- Temporal: timing, latency, synchronization
- Data: format, rate, protocol
-->

### 9.1 Camera ↔ Trigger Circuit Interface

**Interface:** Camera Trigger Input  
**Connector (Camera Side):** [TBD - depends on camera selected]  
**Signal Type:** [TBD - voltage pulse, contact closure?]  
**Active State:** [TBD - active high, active low?]  
**Trigger Voltage:** [TBD] V  
**Trigger Current:** [TBD] mA  
**Pulse Width Required:** [TBD] ms minimum  
**Capture Latency After Trigger:** [TBD] ms  
**Reference:** `04_Electrical_Design.md` Section [TBD]

### 9.2 Camera ↔ Power Distribution Interface

**Interface:** Camera Power Input  
**Connector (Camera Side):** [TBD - USB-C, proprietary, NP-FW50 battery?]  
**Voltage Required:** [TBD] V  
**Current Draw (active):** [TBD] mA  
**Current Draw (standby):** [TBD] mA  
**Power Notes:** [TBD - is DC coupling acceptable, or must use battery shape?]  
**Reference:** `04_Electrical_Design.md` Power Architecture section

### 9.3 Camera ↔ Image Transfer Interface

**Interface:** Image Data Transfer  
**Protocol:** [TBD - USB, WiFi, SD card physical swap?]  
**Transfer Rate:** [TBD] MB/s  
**Post-Dive Transfer Method:** [TBD]  
**Reference:** `07_Software_Pipeline.md` Image Ingestion section

---

## 10. Validation Plan

<!--
📚 LEARNING: "Validation" asks: "Did we build the right thing?"
"Verification" asks: "Did we build it right?"

This section defines how you'll test the camera subsystem.
Test cases cross-reference to requirements, proving requirements are met.
-->

| Test ID | Test Name | Requirement | Method | Pass Criteria |
|:--------|:----------|:------------|:-------|:--------------|
| TC-CAM-001 | Sync Accuracy Measurement | REQ-IMG-005 | Photograph synchronized LED/clock | Error < [TBD] ms |
| TC-CAM-002 | Resolution Verification | REQ-IMG-001 | ISO 12233 chart, measure MTF | MTF50 > [TBD] lp/mm |
| TC-CAM-003 | Low-Light Performance | REQ-IMG-004 | Capture at target ISO, assess SNR | SNR > [TBD] dB |
| TC-CAM-004 | Intrinsic Calibration Quality | N/A | Reprojection error | RMS < [TBD] px |
| TC-CAM-005 | Stereo Calibration Quality | N/A | Stereo reprojection error | RMS < [TBD] px |
| TC-CAM-006 | 3D Reconstruction Accuracy | REQ-IMG-001 | Known-size test object | Error < [TBD] mm |
| TC-CAM-007 | Depth Rating (Camera Housing) | REQ-MECH-* | Pressure test before dive | No water ingress to [TBD] m |
| TC-CAM-008 | Field of View Verification | REQ-IMG-007 | Known-size target at known distance | FOV ≥ [TBD]° |

---

## 11. Bill of Materials

<!--
📚 LEARNING: The BOM (Bill of Materials) for the imaging subsystem documents 
every component that you buy or make for this subsystem.

Benefits:
- Cost tracking
- Sourcing planning  
- Revision tracking
- Maintenance reference

Fill this in as you make purchasing decisions (after ADRs are complete).
-->

| Item # | Description | Manufacturer | Part Number | Qty | Unit Cost | Total Cost | Source | Notes |
|:-------|:------------|:-------------|:------------|:----|:----------|:-----------|:-------|:------|
| 001 | Camera (Left) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | ADR-001 |
| 002 | Camera (Right) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | Same as left |
| 003 | Lens (Left) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | ADR-002 |
| 004 | Lens (Right) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | Same as left |
| 005 | Port Glass/Acrylic | [TBD] | [TBD] | 2 | $[TBD] | $[TBD] | [TBD] | ADR-006 |
| 006 | Calibration target | [TBD] | Custom | 1 | $[TBD] | $[TBD] | DIY | Section 8.3 |
| 007 | Strobe/Light (Left) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | Section 7.3 |
| 008 | Strobe/Light (Right) | [TBD] | [TBD] | 1 | $[TBD] | $[TBD] | [TBD] | Same as left |
| | | | | | **Subtotal:** | **$[TBD]** | | |

---

## 12. Open Questions

<!--
📚 LEARNING: Explicitly tracking open questions is professional engineering practice.
It makes you honest about what you don't know yet.
Track these in your requirements doc as well (Q-XXX series).
-->

| Q# | Question | Priority | Research Method | Target Resolution Date |
|:---|:---------|:---------|:----------------|:----------------------|
| Q-CAM-001 | What is the achievable sync accuracy for selected camera? | Critical | Measure empirically after selection | Before build |
| Q-CAM-002 | Does selected camera have global or rolling shutter? | High | Camera spec sheet / manufacturer | During ADR-001 |
| Q-CAM-003 | What calibration model works best for flat port underwater? | High | Literature review (Shortis, Menna) | Before calibration |
| Q-CAM-004 | What strobe power is needed at max working distance? | Medium | Guide number calculation, field test | Before first dive |
| Q-CAM-005 | How often will calibration drift? What triggers recalibration? | Medium | Field experience, tracking reprojection error | Post-first-calibration |
| Q-CAM-006 | Can ChArUco target be used effectively in PNW water clarity? | Low | Pool test | Before open water dive |

---

## 13. Next Steps

<!--
These are ordered by dependency - complete prerequisites before moving forward.
-->

**Immediate (before filling this document):**
- [ ] Resolve Q-001 from `01_Requirements.md` (sync accuracy requirement)
- [ ] Complete literature review: underwater camera calibration
- [ ] Build Pugh matrix in `hardware/electrical/engineering_workbook.xlsx` for cameras
- [ ] Build Pugh matrix for lens selection

**ADR Dependencies:**
- [ ] Complete ADR-001: Camera Selection
- [ ] Complete ADR-002: Lens Selection  
- [ ] Complete ADR-006: Port Design (flat vs dome)
- [ ] Then return and fill in Sections 2, 3, 5, and 9 of this document

**After ADRs:**
- [ ] Build calibration target
- [ ] Procure cameras and lenses
- [ ] Complete dry-land intrinsic calibration
- [ ] Complete pool stereo calibration
- [ ] Run TC-CAM-001 through TC-CAM-006
- [ ] Document results in this document

---

## Revision History

| Version | Date | Author | Changes |
|:--------|:-----|:-------|:--------|
| 0.1 | 2026-02-12 | [Your Name] | Initial template created |
| | | | |

---

*Document cross-references: `01_Requirements.md` | `02_System_Architecture.md` | `04_Electrical_Design.md` | `06_Firmware_Architecture.md` | `07_Software_Pipeline.md` | `docs/decision_log/`*
