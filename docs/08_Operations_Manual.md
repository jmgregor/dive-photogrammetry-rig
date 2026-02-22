# Operations Manual

<!--
📚 WHAT IS AN OPERATIONS MANUAL?

This document tells you (and anyone else) exactly how to use the rig in the field.
It covers: pre-dive setup, in-water operation, post-dive teardown, maintenance,
and troubleshooting. Think of it as the "pilot's checklist" for your system.

Why this matters:
- Prevents costly mistakes (forgetting to check O-rings = flooded housing)
- Ensures consistent data collection across dive sessions
- Documents lessons learned from actual dives
- Makes the system usable by someone other than you

Who writes this: You, as the Field Researcher / Systems Operator
Who reads this: You, pre-dive, every single time

This document CANNOT be written until:
- The physical rig exists (you need to know actual steps)
- The firmware UI is defined (you need to know what the controls do)
- At least one test dive has been completed (real procedures, not guesses)

For now, this is a PLACEHOLDER that defines the intended structure.
Fill it in during and after your first pool/bench test sessions.
-->

**Document Status:** Placeholder — Cannot be written until rig is built  
**Version:** 0.1  
**Last Updated:** 2026-02-13  
**Owner:** [Your Name] - Field Researcher / Systems Operator  
**Phase:** 0 - Project Definition

---

## ⚠️ BLOCKED — Prerequisites Before This Document Can Be Written

This document requires the following to be complete before meaningful content
can be added. These are hard dependencies, not suggestions.

**Hardware:**
- [ ] ADR-001: Camera Selection — defines camera controls and settings
- [ ] ADR-003: Microcontroller — defines user interface (buttons, LEDs, display)
- [ ] ADR-004: Trigger Mechanism — defines how capture is initiated
- [ ] ADR-005: Housing Material — defines assembly/disassembly procedure
- [ ] ADR-006: Port Design — defines port inspection and cleaning procedure
- [ ] ADR-007: Battery Architecture — defines charging and replacement procedure
- [ ] ADR-008: Lighting / Strobe — defines lighting setup and sync verification

**Build Milestones:**
- [ ] First physical prototype assembled
- [ ] Bench test completed (dry run of all procedures)
- [ ] Pool test completed (first wet test, procedures validated)
- [ ] At least one real dive session completed

**Documents:**
- [ ] `06_Firmware_Architecture.md` finalized (to know what UI controls do)
- [ ] `09_Test_Plan.md` written (test procedures inform operational procedures)

---

## Intended Structure (Fill In After Build)

When the rig exists, this document will cover:

### 1. Pre-Dive Checklist
Step-by-step checklist before entering water:
- Housing inspection (O-rings, seals, port cleanliness)
- Camera settings verification (ISO, aperture, shutter speed, format)
- Battery charge check
- SD card formatting
- Firmware power-on and self-test
- Strobe sync verification
- Rig assembly and cable routing

### 2. Dive Operation Procedures
- Rig handling during descent
- Subject framing and coverage patterns
- Capture rate and overlap guidelines
- Abort procedures (seal failure indicators, etc.)

### 3. Post-Dive Procedures
- Rinse procedures (fresh water soak, drying)
- Housing opening sequence
- Data offload (SD card to laptop)
- Battery removal and charging
- O-ring inspection and maintenance schedule

### 4. Maintenance Schedule
- Per-dive: O-ring inspection
- Monthly: O-ring replacement
- After flood: full disassembly protocol

### 5. Troubleshooting Guide
- Camera not triggering
- Strobe not syncing
- Housing fogging (condensation)
- Post-dive data corruption

### 6. Field Repair Procedures
- O-ring emergency replacement
- Camera setting reset
- Firmware recovery

---

## Notes for When You Return to This Document

<!--
When you first assemble the rig, walk through the motions DRY (no water)
and write down every step as you do it. That becomes Section 1.

After your first pool test, update based on what you actually did vs. what
you planned. The real procedure will differ from what you imagine now.

Good operations manuals are written by operators, not engineers.
Put on your Field Researcher hat when you write this.
-->

- Document actual steps from the first bench test
- Note any steps that were unexpectedly difficult or error-prone
- Add photos or diagrams for complex assembly steps
- Create a laminated quick-reference card for the dive bag

---

## Revision History

| Version | Date | Author | Changes |
|:--------|:-----|:-------|:--------|
| 0.1 | 2026-02-13 | [Your Name] | Placeholder created, structure defined |
| | | | |
