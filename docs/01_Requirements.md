# Product Requirements Document (PRD)

<!--
📚 LEARNING NOTES - WHAT IS A PRD?

A PRD (Product Requirements Document) answers the question: "WHAT must this system do?"
It is intentionally separate from HOW you'll build it (that's the Architecture doc).

Industry perspective:
- Written by Product Managers (your PM hat)
- Reviewed by Engineering (your Architect/Engineer hat)
- Used to validate designs (your Test Engineer hat)

Key principle: Requirements should be:
- TESTABLE (you can verify if it's met)
- MEASURABLE (has specific criteria)
- IMPLEMENTATION-AGNOSTIC (doesn't prescribe HOW)
- TRACEABLE (links to tests and architecture)

Example:
✅ GOOD: "System shall capture images with <5ms sync accuracy"
❌ BAD: "System shall use Arduino for triggering" (prescribes HOW)
❌ BAD: "Cameras should be synchronized" (not measurable)
-->

**Document Status:** [Draft / In Review / Approved]  
**Version:** 0.1  
**Last Updated:** 2026-02-12  
**Owner:** [Your Name] - PM & Systems Architect  
**Phase:** 0 - Project Definition

---

## 1. Document Purpose & Scope

<!--
💡 TIP: Always start a requirements doc by defining what it covers.
This prevents confusion about what's "in scope" for THIS document.
-->

This PRD defines the functional and non-functional requirements for the Underwater Photogrammetry Rig.

**What this document contains:**
- User personas and use cases
- Functional requirements (what the system must DO)
- Non-functional requirements (how WELL it must do it)
- Constraints and assumptions
- Open questions requiring trade studies

**What this document does NOT contain:**
- Design decisions (covered in Architecture doc)
- Implementation details (covered in design specs)
- Test procedures (covered in Test Plan)

**Related Documents:**
- `00_Context.md` - Project vision and competitive analysis
- `02_System_Architecture.md` - How requirements will be met
- `06_Test_Plan.md` - How requirements will be validated

---

## 2. User Personas

<!--
📚 LEARNING: Personas represent different stakeholders who interact with your system.

Even in a solo project where YOU are the user, defining personas helps you think about
different "modes" of operation and different priorities.

Industry tip: Keep personas crisp - name, role, goals, pain points.
Avoid writing full backstories (this isn't creative writing).
-->

### Persona 1: The Diver/Operator
**Name:** [Give it a name, e.g., "Technical Diver Terry"]  
**Role:** Operates the rig underwater  
**Environment:** Cold water (0-15°C), low visibility (2-10m), wearing drysuit with thick gloves  

**Goals:**
- Capture high-quality stereo image pairs
- Confirm system is working correctly underwater
- Complete dive without equipment failures

**Pain Points:**
- Limited dexterity with thick gloves
- Cannot see small LCD screens underwater
- Time pressure (limited air supply)
- Risk of damaging expensive equipment

**Key Quote:** _"I need to know the system is working WITHOUT having to surface to check."_

---

### Persona 2: The Data Processor
**Name:** [e.g., "Post-Processing Pat"]  
**Role:** Processes images into 3D models after the dive  
**Environment:** Desktop PC, comfortable office setting, unlimited time  

**Goals:**
- Efficiently process hundreds of images
- Achieve high-quality 3D reconstruction
- Maintain organized data across multiple dives

**Pain Points:**
- Manual file renaming is tedious
- Image pairs need to be matched correctly
- Color correction needed for underwater images
- Large file sizes (RAW images)

**Key Quote:** _"I don't want to spend 2 hours renaming files before I can even start processing."_

---

### Persona 3: The Field Technician
**Name:** [e.g., "Setup Sam"]  
**Role:** Prepares and maintains equipment  
**Environment:** Dive boat or shore, limited time before dive, no specialized tools  

**Goals:**
- Quick pre-dive setup and checks
- Reliable leak prevention
- Field-serviceable with common tools

**Pain Points:**
- Limited bench space on boat
- Cannot run back to shop for specialized tools
- Need to trust waterproof seals

**Key Quote:** _"If I can't fix it with a dive knife and duct tape, it's not coming on the boat."_

---

## 3. Use Cases

<!--
📚 LEARNING: Use cases describe HOW users will interact with the system.

Format: Actor → Action → System Response
Focus on the "happy path" (normal operation) and key error cases.

Industry tip: Number use cases for traceability (UC-001, UC-002, etc.)
These IDs will link to test cases later.
-->

### UC-001: Capture Stereo Image Pair (Primary Use Case)

**Preconditions:**
- System is powered on
- Cameras are ready (not in sleep mode)
- SD cards have available space

**Actor:** The Diver

**Main Flow:**
1. Diver positions rig 1-3 meters from subject
2. Diver presses trigger button
3. System sends sync signal to both cameras
4. Both cameras capture image simultaneously
5. System provides visual confirmation (LED blink)
6. Diver waits for confirmation before repositioning

**Postconditions:**
- Two synchronized images saved to SD cards
- Image pair has matching timestamps (within tolerance)

**Alternate Flows:**
- **ALT-001a:** If one camera fails to trigger → Red LED flash, log error
- **ALT-001b:** If SD card full → Error indication, prevent trigger
- **ALT-001c:** If battery low → Warning indication, allow operation but log

---

### UC-002: Pre-Dive System Check

**Preconditions:**
- System assembled
- Cameras installed
- Fresh batteries

**Actor:** The Field Technician

**Main Flow:**
1. Close housing, verify O-rings seated
2. Power on system
3. Press test trigger 3x
4. Verify both cameras fire each time
5. Check status LED shows green
6. Verify no moisture in housing (visual inspection)

**Postconditions:**
- System verified operational
- Ready for water deployment

---

### UC-003: Post-Dive Data Offload

**Preconditions:**
- Dive complete
- System retrieved and rinsed
- Housing dried and opened

**Actor:** The Data Processor

**Main Flow:**
1. Remove SD cards from both cameras
2. Insert into PC card reader
3. Run ingest script with dive number/location
4. Script copies files, renames with timestamps, matches pairs
5. Verify file count matches expected (LEFT count == RIGHT count)
6. Store original SD card images as backup

**Postconditions:**
- Images organized in `/data/dive_XX/` structure
- Ready for processing pipeline

---

<!--
💡 TIP: Add 3-5 key use cases. Don't try to document every tiny interaction.
Focus on:
1. Primary use case (the main thing the system does)
2. Setup/initialization
3. Error recovery
4. Maintenance/service
-->

---

## 4. Functional Requirements

<!--
📚 LEARNING: Functional requirements define WHAT the system must DO.

Industry standard format: "System SHALL [action] [condition]"
- Use "SHALL" for mandatory (must have)
- Use "SHOULD" for important but not critical
- Use "MAY" for optional

Naming convention: REQ-[SUBSYSTEM]-[NUMBER]
- REQ-IMG-001 = Image subsystem requirement #1
- REQ-SYNC-001 = Synchronization requirement #1

This naming allows traceability:
REQ-IMG-001 → ARCH-CAM-001 (architecture) → TC-IMG-001 (test case)
-->

### 4.1 Image Capture Subsystem

**REQ-IMG-001: Image Resolution**
- System SHALL capture images with minimum [TBD] megapixels resolution
- **Rationale:** Photogrammetry requires sufficient detail for feature detection
- **Verification:** `TC-IMG-001` - Measure captured image resolution
- **Priority:** P0 (Must Have)

<!--
💡 FILL IN GUIDANCE: Research photogrammetry requirements.
Typical range: 12-24MP for good reconstruction at 1-3m distance.
Don't just guess - find academic papers or Agisoft recommendations.
-->

**REQ-IMG-002: RAW Format Support**
- System SHALL capture images in uncompressed RAW format
- **Rationale:** Allows maximum post-processing flexibility for underwater color correction
- **Verification:** `TC-IMG-002` - Confirm file format is .ARW/.DNG/etc., not .JPG
- **Priority:** P0 (Must Have)

**REQ-IMG-003: Exposure Control**
- System SHALL support manual exposure control (ISO, shutter speed, aperture)
- **Rationale:** Underwater lighting varies significantly; auto-exposure unreliable
- **Verification:** `TC-IMG-003` - Manually set exposure parameters, verify in EXIF
- **Priority:** P0 (Must Have)

**REQ-IMG-004: Image Metadata**
- Each image SHALL include EXIF data with:
  - Capture timestamp (millisecond precision)
  - Exposure settings (ISO, shutter, aperture)
  - Camera serial number or identifier
- **Rationale:** Required for image pairing and calibration
- **Verification:** `TC-IMG-004` - Extract EXIF, verify all fields present
- **Priority:** P0 (Must Have)

**REQ-IMG-005: Storage Capacity**
- System SHALL support minimum 200 image pairs per dive
- **Rationale:** Typical dive produces 150-300 captures; need headroom
- **Verification:** `TC-IMG-005` - Calculate: SD card size ÷ avg file size ≥ 200
- **Priority:** P1 (Should Have)

---

### 4.2 Synchronization Subsystem

<!--
💡 CRITICAL SECTION: This is the heart of your technical challenge.
Sync accuracy directly impacts 3D reconstruction quality.
-->

**REQ-SYNC-001: Trigger Timing Accuracy**
- Both cameras SHALL trigger within [TBD] milliseconds of each other
- **Rationale:** [Research needed: What sync accuracy does photogrammetry require?]
- **Verification:** `TC-SYNC-001` - Photograph millisecond timer, measure delta
- **Priority:** P0 (Must Have)
- **OPEN QUESTION:** What is the actual requirement? Need literature review or expert input.

<!--
📚 LEARNING OPPORTUNITY: This is your first "TBD" that requires research.

How to answer this:
1. Search: "photogrammetry camera synchronization accuracy requirements"
2. Check Agisoft forum, photogrammetry papers
3. Look at commercial stereo rigs (what do they spec?)
4. Conduct your own test: Capture same scene with 1ms, 10ms, 100ms delta - how does model quality degrade?

Document your findings in /research/sync_requirements.md
-->

**REQ-SYNC-002: Sync Confirmation**
- System SHALL provide visual indication when both cameras successfully trigger
- **Rationale:** Diver needs immediate feedback that capture succeeded
- **Verification:** `TC-SYNC-002` - Trigger system, observe LED response
- **Priority:** P0 (Must Have)

**REQ-SYNC-003: Sync Failure Detection**
- System SHALL detect when only one camera triggers
- System SHALL provide distinct visual indication of failure (different from success)
- **Rationale:** Prevents wasted captures with only one image
- **Verification:** `TC-SYNC-003` - Disconnect one camera, trigger, verify error LED
- **Priority:** P0 (Must Have)

**REQ-SYNC-004: Trigger Modes**
- System SHALL support single-shot trigger mode
- System SHOULD support continuous/burst mode [TBD: frames per second]
- **Rationale:** Single shot for most cases, burst for moving subjects
- **Verification:** `TC-SYNC-004` - Test both modes, measure timing consistency
- **Priority:** P0 (single), P2 (burst)

---

### 4.3 Mechanical/Housing Subsystem

**REQ-MECH-001: Depth Rating**
- Housing SHALL maintain waterproof integrity to minimum [TBD]m depth
- **Rationale:** Typical recreational diving depth; safety margin required
- **Verification:** `TC-MECH-001` - Pressure chamber test to 1.5x rated depth
- **Priority:** P0 (Must Have)

<!--
💡 FILL IN: What depth do you realistically dive to?
- Recreational limit: 40m (130ft)
- Your typical dives: [?]
- Safety factor: Test to 1.5x operating depth
-->

**REQ-MECH-002: Buoyancy**
- System (with cameras) SHALL be within ±200g of neutral buoyancy in seawater
- **Rationale:** Must not affect diver's trim; easy to maneuver
- **Verification:** `TC-MECH-002` - Weigh in air and water, calculate buoyancy
- **Priority:** P0 (Must Have)

**REQ-MECH-003: Camera Baseline Adjustability**
- Camera separation (baseline) SHALL be adjustable from [TBD]mm to [TBD]mm
- Baseline SHALL remain rigid during operation (no flex)
- **Rationale:** Allows optimization for subject distance (close-up vs wide-area)
- **Verification:** `TC-MECH-003` - Measure baseline at min/max, apply load, re-measure
- **Priority:** P1 (Should Have)

<!--
📚 LEARNING: Stereo baseline affects depth range.
- Wider baseline = better for distant subjects
- Narrower baseline = better for close subjects
- Typical range: 100-200mm for 0.5-5m subject distance

Research photogrammetry textbooks for baseline vs distance ratios.
-->

**REQ-MECH-004: Port Design**
- Optical ports SHALL NOT introduce visible distortion in center 80% of image
- Ports SHALL be serviceable (replaceable if scratched)
- **Rationale:** Scratched ports degrade image quality
- **Verification:** `TC-MECH-004` - Photograph test grid, check for distortion
- **Priority:** P0 (Must Have)

**REQ-MECH-005: Physical Durability**
- System SHALL survive 1 meter drop onto hard surface (with cameras installed)
- **Rationale:** Boat handling, shore entry scenarios
- **Verification:** `TC-MECH-005` - Drop test (use dummy weights if afraid to use real cameras!)
- **Priority:** P1 (Should Have)

**REQ-MECH-006: O-Ring Access**
- All O-rings SHALL be user-replaceable without specialized tools
- **Rationale:** Field maintenance capability
- **Verification:** `TC-MECH-006` - Remove and reinstall all O-rings with dive knife only
- **Priority:** P1 (Should Have)

---

### 4.4 Power Subsystem

**REQ-PWR-001: Operating Duration**
- System SHALL operate continuously for minimum 60 minutes
- **Rationale:** Typical dive duration is 45-60 minutes; need full coverage
- **Verification:** `TC-PWR-001` - Run timelapse mode until battery depletion
- **Priority:** P0 (Must Have)

**REQ-PWR-002: Battery Replacement**
- Batteries SHALL be replaceable without opening waterproof housing
- **Rationale:** Allows surface interval battery swap without risk
- **Priority:** P2 (Could Have)

<!--
💡 TIP: This is a "nice to have" - adds significant design complexity.
Consider deferring to V2 unless you plan multi-dive trips.
-->

**REQ-PWR-003: Power Indication**
- System SHALL indicate remaining battery capacity
- Minimum: Low battery warning before depletion
- **Rationale:** Prevents running out of power mid-dive
- **Verification:** `TC-PWR-003` - Discharge battery, verify warning triggers at [TBD]%
- **Priority:** P1 (Should Have)

**REQ-PWR-004: Power Distribution**
- System SHALL isolate camera power from control electronics
- **Rationale:** Camera fault should not disable sync controller
- **Verification:** `TC-PWR-004` - Short camera power, verify controller continues operating
- **Priority:** P1 (Should Have)

---

### 4.5 User Interface Subsystem

**REQ-UI-001: Trigger Control**
- Trigger button SHALL be operable while wearing 5mm neoprene gloves
- **Rationale:** Drysuit gloves limit dexterity
- **Verification:** `TC-UI-001` - Test with gloved hand
- **Priority:** P0 (Must Have)

**REQ-UI-002: Status Indicators**
- All status LEDs SHALL be visible in bright sunlight
- All status LEDs SHALL be visible in 2m visibility underwater
- **Rationale:** Need feedback in all operational conditions
- **Verification:** `TC-UI-002` - Test outdoors (day) and in murky water
- **Priority:** P0 (Must Have)

**REQ-UI-003: Mounting Points**
- System SHALL include standard 1/4"-20 threaded mounting points
- **Rationale:** Compatibility with camera accessories (tripods, BCD mounts)
- **Verification:** `TC-UI-003` - Mount to standard accessories, verify secure
- **Priority:** P1 (Should Have)

---

### 4.6 Software/Data Management

**REQ-SW-001: File Naming Convention**
- Ingest software SHALL rename files to format: `[CAMERA]_[YYYY-MM-DD]_[HH-MM-SS-mmm].[ext]`
  - Example: `LEFT_2026-02-15_14-23-45-123.ARW`
- **Rationale:** Sortable, timestamp-based, clear camera identification
- **Verification:** `TC-SW-001` - Process sample images, verify naming
- **Priority:** P0 (Must Have)

**REQ-SW-002: Image Pairing Validation**
- Ingest software SHALL verify LEFT count == RIGHT count
- Software SHALL generate warning report if counts mismatch
- **Rationale:** Catch missing images before processing
- **Verification:** `TC-SW-002` - Test with intentional mismatch
- **Priority:** P0 (Must Have)

**REQ-SW-003: Processing Automation**
- Software SHALL support batch processing of full dive (no manual per-image interaction)
- **Rationale:** Processing 200+ images manually is impractical
- **Verification:** `TC-SW-003` - Process 200 image pairs without user intervention
- **Priority:** P1 (Should Have)

**REQ-SW-004: Calibration Profiles**
- Software SHALL support loading pre-calibrated camera lens profiles
- Software SHALL preserve calibration across multiple dive sessions
- **Rationale:** Avoid recalibrating every time
- **Verification:** `TC-SW-004` - Calibrate once, verify profile loads in subsequent processing
- **Priority:** P1 (Should Have)

---

## 5. Non-Functional Requirements (NFRs)

<!--
📚 LEARNING: Non-functional requirements define HOW WELL the system performs.

Categories:
- Performance (speed, throughput)
- Reliability (MTBF, error rates)
- Usability (learnability, efficiency)
- Maintainability (serviceability, documentation)
- Portability (environments supported)
- Security (data protection - less relevant for this project)

Format: Same as functional (SHALL statements), but focus on quality attributes.
-->

### 5.1 Performance

**NFR-PERF-001: Processing Throughput**
- Image processing pipeline SHALL complete 500 image pairs in ≤8 hours on consumer hardware
- **Definition:** Consumer hardware = 8-core CPU, 16GB RAM, no GPU acceleration required
- **Rationale:** Reasonable overnight processing time
- **Verification:** `TC-PERF-001` - Time actual processing run
- **Priority:** P1 (Should Have)

**NFR-PERF-002: 3D Reconstruction Accuracy**
- Final 3D model SHALL achieve ≤5cm positional accuracy at 2m subject distance
- **Measurement:** Compare known-dimension calibration object to model measurements
- **Rationale:** Sufficient for dive site mapping
- **Verification:** `TC-PERF-002` - Model calibration object, measure dimensional error
- **Priority:** P0 (Must Have)

<!--
💡 RESEARCH NEEDED: What accuracy is achievable with photogrammetry?
Check academic papers for typical error rates at various distances.
-->

**NFR-PERF-003: Setup Time**
- Experienced user SHALL complete pre-dive setup in ≤15 minutes
- **Includes:** Assembly, O-ring check, power-on, sync test
- **Rationale:** Practical boat deployment timeframe
- **Verification:** `TC-PERF-003` - Timed procedure with stopwatch
- **Priority:** P1 (Should Have)

---

### 5.2 Reliability

**NFR-REL-001: Mean Dives Between Failure (MDBF)**
- System SHALL complete minimum 20 dives before requiring component replacement
- **Excludes:** Consumables (batteries, O-rings)
- **Rationale:** Season-long reliability (weekly diving for 5 months)
- **Verification:** `TC-REL-001` - Field testing log
- **Priority:** P1 (Should Have)

**NFR-REL-002: Sync Success Rate**
- Sync SHALL succeed ≥99% of trigger attempts under normal operation
- **Rationale:** 1% failure = ~2 failures per 200 image dive (acceptable)
- **Verification:** `TC-REL-002` - Trigger 1000x, count failures
- **Priority:** P0 (Must Have)

**NFR-REL-003: Data Integrity**
- Zero image corruption during normal operation
- **Measurement:** All captured images readable, no partial writes
- **Verification:** `TC-REL-003` - Verify all images from 10 dives load without errors
- **Priority:** P0 (Must Have)

---

### 5.3 Usability

**NFR-USE-001: Documentation Completeness**
- System SHALL include photo-illustrated assembly instructions
- Instructions SHALL assume no prior electronics experience
- **Rationale:** Enables others to replicate (open-source goal)
- **Verification:** `TC-USE-001` - Have non-technical person follow instructions
- **Priority:** P1 (Should Have)

**NFR-USE-002: Error Messages**
- All error conditions SHALL have clear, actionable error messages
- **Example:** "Right camera not responding - check cable connection" (not "Error code 0x04")
- **Verification:** `TC-USE-002` - Induce each error, verify message clarity
- **Priority:** P1 (Should Have)

---

### 5.4 Maintainability

**NFR-MAINT-001: Modular Design**
- All major subsystems (cameras, trigger controller, housing) SHALL be separable
- **Rationale:** Allows testing/replacing components independently
- **Verification:** `TC-MAINT-001` - Remove/reinstall each subsystem
- **Priority:** P1 (Should Have)

**NFR-MAINT-002: Firmware Updateability**
- Firmware SHALL be updatable without hardware modification
- **Rationale:** Bug fixes and feature additions post-deployment
- **Verification:** `TC-MAINT-002` - Flash new firmware via USB/wireless
- **Priority:** P1 (Should Have)

**NFR-MAINT-003: Design File Availability**
- All CAD files SHALL export to neutral formats (.STEP, .STL)
- All schematics SHALL export to PDF
- **Rationale:** Open-source accessibility, tool independence
- **Verification:** `TC-MAINT-003` - Open exported files in multiple CAD programs
- **Priority:** P1 (Should Have)

---

### 5.5 Cost

**NFR-COST-001: Bill of Materials**
- Total BOM cost (excluding cameras) SHALL be ≤$1,500 USD
- **Includes:** Housing materials, electronics, fasteners, seals
- **Excludes:** Cameras, tools, one-time expenses (software licenses)
- **Verification:** `TC-COST-001` - Sum actual purchase receipts
- **Priority:** P0 (Must Have)

**NFR-COST-002: Per-Dive Consumables**
- Consumable cost per dive SHALL be ≤$10 USD
- **Includes:** Batteries, O-ring grease, eventual O-ring replacement
- **Verification:** `TC-COST-002` - Track expenses over 20 dives, calculate average
- **Priority:** P2 (Could Have)

---

### 5.6 Portability

**NFR-PORT-001: Travel Size**
- Assembled system SHALL fit within airline carry-on dimensions (22" × 14" × 9")
- **Rationale:** Dive travel with gear
- **Verification:** `TC-PORT-001` - Measure packaged system
- **Priority:** P1 (Should Have)

**NFR-PORT-002: Software Platform Support**
- Processing software SHALL run on Windows, macOS, and Linux
- **Rationale:** Tool accessibility
- **Verification:** `TC-PORT-002` - Test on all three OS
- **Priority:** P2 (Could Have)

---

## 6. Constraints & Assumptions

<!--
📚 LEARNING: This section documents external factors you cannot change.

Constraints = hard limits
Assumptions = things you believe to be true (but could be wrong - validate these!)
-->

### 6.1 Constraints

**Technical:**
- Must work with off-the-shelf cameras (no custom sensor integration)
- Limited to visible light spectrum (no infrared/UV)
- No real-time processing (offline workflow only)

**Operational:**
- Dive depths limited to recreational range (≤40m)
- Water visibility must be ≥1m (photogrammetry fails in zero-vis)
- Solo diver operation (no support team)

**Economic:**
- Total project budget: $2,500 (including cameras)
- No recurring subscription costs (prefer one-time software purchases or open-source)

**Skills/Resources:**
- Access to 3D printer (for prototyping)
- Basic soldering capability
- No access to professional machine shop (CNC outsourcing OK if budgeted)

### 6.2 Assumptions

<!--
💡 IMPORTANT: These are things you ASSUME but haven't verified.
Mark assumptions as [VALIDATED] or [UNVALIDATED] as you research.

If an assumption turns out false, it may invalidate requirements!
-->

**Technical Assumptions:**
- [UNVALIDATED] Photogrammetry can tolerate [TBD]ms camera sync delta
- [UNVALIDATED] Consumer cameras provide sufficient image quality for reconstruction
- [UNVALIDATED] 3D printed housing can achieve reliable waterproof seal

**Operational Assumptions:**
- [VALIDATED] User has advanced open water certification
- [UN VALIDATED] Processing can complete on user's existing PC hardware
- [UNVALIDATED] Dive sites have sufficient ambient light (no artificial lighting required)

**Economic Assumptions:**
- [UNVALIDATED] Component costs remain stable (no supply chain issues)
- [UNVALIDATED] No expensive software licenses required (Metashape alternatives exist)

<!--
💡 ACTION: As you conduct research and trade studies, update these!
When you validate an assumption, document HOW you validated it.

Example:
- [VALIDATED - via testing] 3D printed PETG with O-ring groove achieves IP68 seal
  Tested in pressure chamber to 45m equivalent, zero leakage.
-->

---

## 7. Requirements Traceability Matrix

<!--
📚 LEARNING: The traceability matrix links requirements → architecture → tests.

This is a formal systems engineering practice. For a small project, a simple table works.
For larger projects, tools like DOORS or Jama are used.

Format:
Requirement ID → Architecture Element → Test Case → Status

This ensures:
1. Every requirement has a design that implements it
2. Every requirement has a test that validates it
3. No "orphan" requirements that aren't implemented/tested
-->

| Req ID | Requirement Summary | Architecture Reference | Test Case | Status |
|:---|:---|:---|:---|:---|
| REQ-IMG-001 | Image resolution ≥[TBD]MP | `02_Architecture.md` § Camera Selection | TC-IMG-001 | [Not Designed] |
| REQ-SYNC-001 | Sync accuracy ≤[TBD]ms | `02_Architecture.md` § Trigger Subsystem | TC-SYNC-001 | [Not Designed] |
| REQ-MECH-001 | Depth rating ≥[TBD]m | `02_Architecture.md` § Housing Design | TC-MECH-001 | [Not Designed] |
| ... | | | | |

<!--
💡 TIP: You'll fill in the "Architecture Reference" column after you write 02_Architecture.md.
Start with just Req ID and Test Case columns for now.

As project progresses, status values:
- [Not Designed] → [Designed] → [Implemented] → [Tested] → [Validated]
-->

---

## 8. Open Questions & Required Trade Studies

<!--
📚 LEARNING: It's OK (even expected!) to have unanswered questions in a requirements doc.

The key is to:
1. Identify what you DON'T know
2. Document how you'll find the answer
3. Track who's responsible (in solo project: future you!)
4. Set a deadline for resolution

Format: Question → Answer Method → Owner → Due Date → Resolution
-->

### 8.1 Technical Questions

**Q-001: What camera synchronization accuracy is required for photogrammetry?**
- **Answer Method:** Literature review + experimental testing
- **Research Plan:** 
  1. Search academic papers on multi-view stereo requirements
  2. Check Agisoft documentation/forums
  3. Conduct test: capture calibration object with varying sync deltas (1ms, 10ms, 100ms)
  4. Process each dataset, measure reconstruction error
- **Owner:** [You - Systems Architect hat]
- **Due Date:** [Set realistic date - e.g., 2 weeks]
- **Resolution:** [To be filled in after research complete]

**Q-002: What camera sensor size/resolution is optimal for underwater low-light photogrammetry?**
- **Answer Method:** Competitive analysis + trade study
- **Research Plan:**
  1. Survey existing underwater photogrammetry rigs (cameras used)
  2. Compare sensor sizes: 1/2.3" (action cam) vs 1" (compact) vs APS-C vs Full Frame
  3. Research low-light performance metrics (ISO performance, dynamic range)
  4. Create Pugh matrix in engineering_workbook.xlsx
- **Owner:** [You - Camera Architect hat]
- **Due Date:** [Date]
- **Resolution:** [TBD]

**Q-003: Can 3D printed housing reliably achieve IP68 seal?**
- **Answer Method:** Prototype testing
- **Research Plan:**
  1. Research 3D printed waterproof enclosures (search: "3D printed underwater housing")
  2. Design test housing with O-ring groove
  3. Print in PETG/ABS, test in pressure chamber
  4. If fails: evaluate alternatives (CNC polycarbonate, commercial housing modification)
- **Owner:** [You - Mechanical Engineer hat]
- **Due Date:** [Date - allow time for print + test iterations]
- **Resolution:** [TBD]

### 8.2 Operational Questions

**Q-004: What is realistic image count per dive?**
- **Answer Method:** Field data collection
- **Research Plan:**
  1. Estimate: typical 45min dive, 10-second intervals = ~270 captures (aggressive)
  2. Realistic: manual trigger, repositioning = ~150-200 captures
  3. Validate: conduct test dive, count actual captures
- **Owner:** [You - Field Operator hat]
- **Due Date:** [Can defer until prototype ready]
- **Resolution:** [TBD]

### 8.3 Requirements Questions

**Q-005: What [TBD] values should be set for incomplete requirements?**
- **List all requirements marked [TBD]:**
  - REQ-IMG-001: Minimum megapixels
  - REQ-SYNC-001: Sync timing tolerance
  - REQ-MECH-001: Depth rating
  - REQ-MECH-003: Camera baseline range
  - ... [complete this list]
  
- **Answer Method:** After trade studies complete, values flow from component selections
- **Owner:** [You - Product Manager hat]
- **Due Date:** [Before Architecture doc starts]
- **Resolution:** [TBD]

---

## 9. Requirement Prioritization (MoSCoW)

<!--
📚 LEARNING: MoSCoW method helps you make trade-off decisions.

Must Have (P0): System is useless without this
Should Have (P1): Important, but workarounds exist
Could Have (P2): Nice to have, low priority
Won't Have: Explicitly out of scope for this version

When budget/time constrained, cut from bottom up (drop P2s, then P1s if needed).
-->

### Must Have (P0) - Version 1.0 Delivery Blockers
_System will not work without these_

- REQ-IMG-001: Sufficient resolution
- REQ-IMG-002: RAW format
- REQ-SYNC-001: Sync accuracy
- REQ-SYNC-002: Sync confirmation
- REQ-MECH-001: Depth rating
- REQ-MECH-002: Neutral buoyancy
- REQ-PWR-001: 60min operating duration
- REQ-UI-001: Glove-operable controls
- NFR-COST-001: ≤$1,500 BOM

### Should Have (P1) - Important Features
_Would significantly impact usability, but not total failures_

- REQ-IMG-005: 200 image pair capacity
- REQ-MECH-003: Adjustable baseline
- REQ-PWR-003: Battery indicator
- REQ-SW-003: Batch processing automation
- NFR-PERF-001: ≤8hr processing time
- NFR-PORT-001: Travel-sized

### Could Have (P2) - Nice to Have
_Would be cool, but easily deferred to V2_

- REQ-SYNC-004: Burst mode
- REQ-PWR-002: In-water battery swap
- NFR-COST-002: ≤$10 per-dive consumables
- NFR-PORT-002: Cross-platform software

### Won't Have (This Version)
_Explicitly deferred to avoid scope creep_

- Real-time 3D preview
- Video capture
- AI-based object recognition
- Cloud processing integration
- Multi-rig synchronization
- Depths >40m

---

## 10. Approval & Sign-Off

<!--
📚 LEARNING: In industry, requirements docs require formal approval before moving to design.

For a solo project, this is YOUR commitment to yourself:
"I will design to meet THESE requirements, not add random features mid-project."

Treat this seriously - scope creep kills projects!
-->

**Requirements Author:** [Your Name]  
**Date:** [Date completed]

**Review & Approval:**
- [ ] **Product Manager (You):** Requirements are complete and testable
- [ ] **Systems Architect (You):** Requirements are feasible and traceable
- [ ] **Test Engineer (You):** Requirements can be validated with defined test cases

**Approval Date:** [Date you finalize this]

**Change Control:**
- Minor changes (clarifications, [TBD] fill-ins): Update doc, note in revision history
- Major changes (new requirements, scope changes): Requires re-approval + impact analysis

---

## Revision History

| Version | Date | Author | Changes |
|:---|:---|:---|:---|
| 0.1 | 2026-02-12 | [Your Name] | Initial draft from template |
| | | | |

---

<!--
📚 FINAL LEARNING NOTES:

Congratulations - you now have a professional-grade PRD template!

Next steps:
1. Fill in all [TBD] values as you conduct research
2. Answer open questions through trade studies
3. Update traceability matrix as you design architecture
4. Use this as the "contract" for what V1.0 will deliver

This document will evolve - that's normal! But always:
- Document WHY requirements change
- Assess impact of changes (cost, schedule, risk)
- Update linked documents (architecture, tests)

Good PRDs prevent:
- Feature creep ("wouldn't it be cool if...")
- Scope bloat (trying to do too much)
- Design rework (building wrong thing)

Invest time here - it pays dividends later!
-->
