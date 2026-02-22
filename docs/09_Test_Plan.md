# Test Plan

<!--
📚 WHAT IS A TEST PLAN?

A test plan defines HOW you will verify that your system meets its requirements.
Every requirement in 01_Requirements.md should have at least one test case here.

"If it's not tested, it doesn't work."

Test types you'll run:
- Unit tests: Individual components in isolation (trigger circuit, firmware module)
- Integration tests: Subsystems working together (MCU + cameras + trigger)
- System tests: Full rig behavior (end-to-end capture and processing)
- Acceptance tests: Does the final product meet the original requirements?

Why write this before building?
- Forces you to think about whether requirements are testable
- Reveals requirements that are vague or unmeasurable (fix them now, not later)
- Creates the acceptance criteria for "done"

Who writes this: Systems Architect / Test Engineer (your hat)
Who reads this: Everyone — it's the definition of success

This document CANNOT be properly written until requirements are finalized
and the architecture is defined, because test cases must be traceable to
specific requirements and must exercise specific components.

The ADR Validation Plans (in each ADR file) are the seeds of this document —
they will be consolidated and expanded here.
-->

**Document Status:** Placeholder — Cannot be written until ADRs and requirements are finalized  
**Version:** 0.1  
**Last Updated:** 2026-02-13  
**Owner:** [Your Name] - Systems Architect / Test Engineer  
**Phase:** 0 - Project Definition

---

## ⚠️ BLOCKED — Prerequisites Before This Document Can Be Written

**Requirements:**
- [ ] `01_Requirements.md` fully completed (no [TBD] in critical requirements)
- [ ] All REQ-XXX IDs finalized (test cases must reference stable IDs)

**Architecture Decisions (All ADRs must be accepted):**
- [ ] ADR-001: Camera Selection
- [ ] ADR-002: Lens Selection
- [ ] ADR-003: Microcontroller
- [ ] ADR-004: Trigger Mechanism
- [ ] ADR-005: Housing Material
- [ ] ADR-006: Port Design
- [ ] ADR-007: Battery Architecture
- [ ] ADR-008: Lighting / Strobe

**Documents:**
- [ ] `03_Camera_Architecture.md` filled in (defines imaging test criteria)
- [ ] `04_Electrical_Design.md` filled in (defines electrical test criteria)
- [ ] `05_Mechanical_Design.md` filled in (defines pressure/seal test criteria)

---

## Intended Structure (Fill In After ADRs Complete)

When architecture decisions are made, this document will contain:

### 1. Test Strategy
- What test phases exist (bench, pool, open water)
- What equipment is needed (oscilloscope, pressure tester, calibration target)
- Pass/fail criteria philosophy

### 2. Test Cases by Subsystem

Each test case will follow this format:
```
TC-XXX-NNN: [Test Case Name]
Requirement: REQ-XXX-NNN
Procedure: [Step-by-step]
Pass Criteria: [Measurable, specific]
Equipment: [What you need]
Phase: [Bench / Pool / Open Water]
Result: [Pass / Fail / Blocked]
Notes: [Observations]
```

**Planned Test Groups:**
- TC-CAM-XXX: Camera imaging and sync tests
- TC-OPT-XXX: Optical and port tests
- TC-SYNC-XXX: Trigger timing and synchronization tests
- TC-ELEC-XXX: Electrical safety and power tests
- TC-MECH-XXX: Housing pressure and seal tests
- TC-FW-XXX: Firmware behavior tests
- TC-SW-XXX: Software pipeline tests
- TC-SYS-XXX: Full system integration tests
- TC-LIGHT-XXX: Lighting sync and exposure tests
- TC-PWR-XXX: Power and battery runtime tests

### 3. Requirements Traceability Matrix
Table mapping every REQ-XXX → TC-XXX, ensuring full coverage.

### 4. Test Schedule
- Bench test phase (no water)
- Pool test phase (controlled environment)
- Open water acceptance test

### 5. Known Test Infrastructure Needed
- Oscilloscope (trigger timing validation)
- Pressure test vessel or dive tank
- Calibration checkerboard target (underwater rated)
- Fresh water rinse tank

---

## Seeds from ADR Validation Plans

When you fill this document in, start by collecting the validation plans
from each ADR — they already contain draft test cases:

- ADR-001 → TC-CAM-001, TC-CAM-002
- ADR-002 → TC-OPT-001, TC-OPT-002
- ADR-003 → TC-FW-001, TC-PWR-001
- ADR-004 → TC-SYNC-001, TC-ELEC-001
- ADR-005 → TC-MECH-001, TC-MECH-002, TC-MECH-003
- ADR-006 → TC-OPT-003, TC-OPT-004
- ADR-007 → TC-PWR-002, TC-PWR-003, TC-MECH-004
- ADR-008 → TC-LIGHT-001, TC-LIGHT-002, TC-PWR-004

These become the starting test case list. Expand from there to cover
all requirements.

---

## Revision History

| Version | Date | Author | Changes |
|:--------|:-----|:-------|:--------|
| 0.1 | 2026-02-13 | [Your Name] | Placeholder created, structure and seeds defined |
| | | | |
