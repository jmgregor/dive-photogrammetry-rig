# ADR-001: Camera Selection

<!--
📚 ARCHITECTURE DECISION RECORD

This is one of the most critical decisions in the entire project.
The camera drives: housing design, port selection, trigger mechanism,
firmware interface, software pipeline, and total system cost.

Complete your trade study in engineering_workbook.xlsx before filling this in.
Reference: 03_Camera_Architecture.md for detailed imaging requirements.
-->

**Status:** Proposed  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name] - Systems Architect / Camera Architect

---

## Context

The imaging subsystem is the core of this photogrammetry rig. Camera selection
drives nearly every other architectural decision: housing geometry, port optics,
trigger circuitry, firmware interface, and post-processing pipeline.

**Key Requirements Driving This Decision:**
- [REQ-IMG-001]: Minimum sensor resolution for photogrammetry accuracy at target range
- [REQ-IMG-002]: Simultaneous dual-camera capture (sync requirement)
- [REQ-SYNC-001]: Camera-to-camera trigger latency (see Q-001 in 01_Requirements.md)
- [NFR-COST-001]: Per-camera cost within budget
- [NFR-SIZE-001]: Camera body must fit within housing envelope

**Critical Constraints:**
- Budget: $[Amount] per camera (×2)
- Must have hardware sync capability (electronic or mechanical shutter trigger)
- Must fit behind chosen port type (flat or dome)
- RAW format required for photogrammetry color accuracy

---

## Decision

[State your decision clearly once trade study is complete]

**Selected Option:** [TBD - pending trade study]

---

## Options Considered

### Option A: [Camera Model]

**Description:** [Brief description]

**Pros:**
- [Advantage 1]
- [Advantage 2]
- [Advantage 3]

**Cons:**
- [Limitation 1]
- [Limitation 2]

**Cost:** $[Amount]

**Trade Study Score:** [Score] / 100

**Reference:** [Link to product page or datasheet]

---

### Option B: [Camera Model]

**Description:** [Brief description]

**Pros:**
- [Advantage 1]
- [Advantage 2]

**Cons:**
- [Limitation 1]
- [Limitation 2]

**Cost:** $[Amount]

**Trade Study Score:** [Score] / 100

**Reference:** [Link]

---

### Option C: [Camera Model]

**Description:** [Brief description]

**Pros:**
- [Advantage 1]
- [Advantage 2]

**Cons:**
- [Limitation 1]
- [Limitation 2]

**Cost:** $[Amount]

**Trade Study Score:** [Score] / 100

**Reference:** [Link]

---

## Rationale

[Explain WHY you chose this option over the alternatives]

**Key Factors:**

**1. Sync Capability**
- [How chosen option's sync mechanism meets REQ-SYNC-001]
- [Jitter measurements or specs]

**2. Image Quality**
- [Sensor size, resolution, and how it meets imaging requirements]

**3. Housing Compatibility**
- [How body dimensions and port compatibility factor in]

**4. Cost / Value**
- [How this fits within budget relative to performance]

**Trade-offs Accepted:**
- [What you're giving up]
- [Why that's acceptable]

**Supporting Evidence:**
- Trade study: `hardware/electrical/engineering_workbook.xlsx` → Camera Selection sheet
- [Research notes, forum links, datasheet references]

---

## Consequences

### Positive Consequences

**What This Enables:**
- Defined housing geometry and port selection (feeds ADR-005, ADR-006)
- Defined trigger interface voltage/protocol (feeds ADR-004)
- Defined RAW format for software pipeline (feeds 07_Software_Pipeline.md)

### Negative Consequences

**Constraints Created:**
- [e.g., Proprietary RAW format requires specific conversion software]
- [e.g., Body dimensions constrain housing internal volume]

**Flexibility Lost:**
- [e.g., Housing designed around this body - camera swap requires housing redesign]

### Risks & Mitigation Strategies

| Risk | Probability | Impact | Mitigation |
|:---|:---|:---|:---|
| Sync jitter exceeds requirement | Med | High | Measure empirically before housing build |
| Camera discontinued / unavailable | Low | High | Identify secondary source or backup model |
| RAW format unsupported in Metashape | Low | Med | Verify Metashape compatibility before purchase |

---

## Validation Plan

**How We'll Verify This Decision:**

- [ ] **Sync Accuracy Test** (`TC-CAM-001`)
  - **Procedure:** Trigger both cameras simultaneously, capture fast-moving subject, measure frame offset
  - **Pass Criteria:** Sync delta < [TBD]ms (from REQ-SYNC-001)
  - **Timeline:** Bench test before housing build

- [ ] **Resolution Adequacy Test** (`TC-CAM-002`)
  - **Procedure:** Capture calibration target at min/max subject distance, run through Metashape
  - **Pass Criteria:** 3D reconstruction error < [TBD]mm
  - **Timeline:** Early prototype phase

- [ ] **Cost Validation**
  - Verify actual procurement cost matches estimate
  - Pass Criteria: Within ±10% of budget

**Rollback Plan:**
If sync jitter fails: evaluate Option B trigger mechanism or consider external sync circuit.

---

## References

**Trade Study:**
- Pugh Matrix: `hardware/electrical/engineering_workbook.xlsx` → Sheet: Camera Selection
- Criteria: Resolution, sync capability, cost, housing fit, RAW support, availability

**Requirements:**
- `01_Requirements.md` → REQ-IMG-001 through REQ-IMG-005, REQ-SYNC-001
- `03_Camera_Architecture.md` → Section 2 (Camera Selection)

**Research:**
- `/research/camera_selection.md` → Your existing research notes
- [Links to datasheets, forum discussions, etc.]

**Related Decisions:**
- ADR-002 (Lens Selection) - depends on camera mount
- ADR-004 (Trigger Mechanism) - depends on camera sync interface
- ADR-005 (Housing Material) - depends on camera body dimensions
- ADR-006 (Port Design) - depends on lens + camera combination

---

## Approval & Sign-Off

**Approved By:**
- [ ] Product Manager (You)
- [ ] Systems Architect (You)
- [ ] Camera Architect (You)

**Approval Date:** [YYYY-MM-DD]

**Next Review:** After bench sync testing

---

## Update History

| Date | Change | Reason |
|:---|:---|:---|
| [YYYY-MM-DD] | Created ADR | Initialized from template |
| | | |

---

## Superseded By

This decision remains active.
