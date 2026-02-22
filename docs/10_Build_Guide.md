# Build Guide

<!--
📚 WHAT IS A BUILD GUIDE?

The build guide is a step-by-step assembly manual for the physical rig.
It documents exactly how to go from a box of parts to a functioning system.

Think of it like an IKEA manual — but written by the person who designed it,
with explanations of WHY each step matters, not just WHAT to do.

Why this matters:
- Documents the assembly process so you can rebuild after modifications
- Captures lessons learned during build ("don't do it this way")
- Makes the project reproducible (open source contribution)
- Forces you to think through assembly sequence before you start cutting

This document is written IN PARALLEL with the build — not before, not after.
The best time to document a step is immediately after you do it.

Who writes this: You, as the Engineer / Mechanical Engineer
Who reads this: Future-you doing V2, and the open-source community

This document CANNOT be written until:
- All ADRs are complete (you need to know what you're building)
- Detailed design is done (CAD, schematics, firmware)
- You have parts in hand and are actually building

For now, this is a PLACEHOLDER that defines the intended structure.
-->

**Document Status:** Placeholder — Cannot be written until detailed design is complete and build begins  
**Version:** 0.1  
**Last Updated:** 2026-02-13  
**Owner:** [Your Name] - Engineer / Mechanical Engineer  
**Phase:** 0 - Project Definition

---

## ⚠️ BLOCKED — Prerequisites Before This Document Can Be Written

**All Architecture Decisions Must Be Final:**
- [ ] ADR-001 through ADR-008 all in "Accepted" status
- [ ] No open [TBD] items in any design document

**Detailed Design Complete:**
- [ ] `03_Camera_Architecture.md` filled in
- [ ] `04_Electrical_Design.md` filled in (schematics complete)
- [ ] `05_Mechanical_Design.md` filled in (CAD complete, drawings exported)
- [ ] `06_Firmware_Architecture.md` filled in (firmware written and tested)

**Physical Prerequisites:**
- [ ] All parts ordered and received (BOM in engineering_workbook.xlsx complete)
- [ ] Tools available (see intended Section 2 below)
- [ ] Workspace prepared

---

## Intended Structure (Fill In During Build)

### 1. Bill of Materials Summary
Reference to `hardware/electrical/engineering_workbook.xlsx` BOM sheet.
Quick list of every part, quantity, and source.

### 2. Tools and Equipment Required
- Mechanical: drill bits, taps, O-ring pick, torque wrench
- Electrical: soldering iron, multimeter, oscilloscope
- Software: firmware flash tool, calibration software

### 3. Safety Precautions
- LiPo battery handling
- Pressure testing safety
- ESD precautions for electronics

### 4. Assembly Sequence

The build must follow this dependency order:

```
1. Housing fabrication (ADR-005)
   └── Port mounting (ADR-006)
       └── Camera mounting (ADR-001)
           └── Lens installation (ADR-002)

2. Electronics assembly (ADR-003, ADR-004, ADR-007)
   └── MCU wiring and trigger circuit
       └── Battery installation
           └── Power-on bench test

3. Integration
   └── Install electronics into housing
       └── Install cameras into housing
           └── Route and secure all cables
               └── First dry-close (no O-ring lube yet)
                   └── O-ring installation and lube
                       └── Final close and pressure test

4. Firmware flash and bench test
5. Lighting mounting and sync test
6. Full system dry-run (bench)
7. Pool test
8. Open water acceptance test
```

### 5. Step-by-Step Procedures
One section per major assembly stage. Written as numbered steps with photos.

### 6. Calibration Procedures
- Camera intrinsic calibration
- Stereo calibration (baseline and convergence)
- Lighting position calibration

### 7. First Power-On Checklist
What to verify before closing the housing for the first time.

### 8. Known Issues and Workarounds
Document build surprises here as you encounter them.
This becomes the most valuable section for anyone who builds V2.

---

## Notes for When You Return to This Document

<!--
The most important habit: document AS YOU BUILD, not after.
Take photos at every stage — even mistakes. Especially mistakes.

After your first build:
- Note what took longer than expected
- Note any steps that should be reordered
- Note any parts that needed modification
- Note any tools you wished you had

That becomes the "Lessons Learned" appendix — the most useful part
of any build guide for the next person.
-->

- Take photos at every assembly stage
- Note torque values and gap measurements as you discover them
- Document any deviations from the original design
- Record firmware version flashed at first power-on

---

## Revision History

| Version | Date | Author | Changes |
|:--------|:-----|:-------|:--------|
| 0.1 | 2026-02-13 | [Your Name] | Placeholder created, intended structure defined |
| | | | |
