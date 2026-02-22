# ADR-004: Trigger Mechanism

<!--
📚 ARCHITECTURE DECISION RECORD

The trigger mechanism is the interface between the microcontroller (ADR-003)
and the cameras (ADR-001). It must fire both cameras within the sync accuracy
requirement — this is the most latency-critical part of the system.

Common approaches:
- Wired electrical trigger (camera remote shutter port)
- IR trigger (emulates remote control)
- USB/PTP trigger (software command over USB)
- Optocoupler-isolated trigger (electrically safe, recommended)

This decision directly determines sync accuracy and housing wiring complexity.
Reference: 04_Electrical_Design.md Section 3 (Trigger Circuit)
-->

**Status:** Proposed  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name] - Systems Architect / Electrical Engineer

**Depends On:** ADR-001 (Camera Selection), ADR-003 (Microcontroller)

---

## Context

Stereo photogrammetry requires both cameras to capture at the same moment.
Any timing offset between exposures causes 3D reconstruction error proportional
to subject motion × time delta. The trigger mechanism must be deterministic,
electrically safe for both cameras, and implementable within the housing.

**Key Requirements Driving This Decision:**
- [REQ-SYNC-001]: Camera-to-camera trigger latency < [TBD]ms
- [REQ-ELEC-001]: No risk of electrical damage to cameras from trigger circuit
- [REQ-MECH-001]: Trigger wiring must route through waterproof housing
- [NFR-REL-001]: Trigger must be reliable across operating temperature range

**Critical Constraints:**
- Camera trigger interface is determined by ADR-001 (may be 2.5mm jack, USB, IR, etc.)
- MCU GPIO voltage must be compatible with or converted for trigger circuit
- Two independent trigger channels required (one per camera)
- Must operate reliably at depth pressure

---

## Decision

[State your decision clearly once trade study is complete]

**Selected Option:** [TBD - pending ADR-001 camera trigger interface research]

---

## Options Considered

### Option A: [Trigger Method]

**Description:** [e.g., Wired optocoupler via 2.5mm remote shutter jack]

**Pros:**
- [Advantage 1]
- [Advantage 2]
- [Advantage 3]

**Cons:**
- [Limitation 1]
- [Limitation 2]

**Cost:** $[Amount]

**Trade Study Score:** [Score] / 100

**Reference:** [Link]

---

### Option B: [Trigger Method]

**Description:** [e.g., IR emitter mimicking wireless remote]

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

### Option C: [Trigger Method]

**Description:** [e.g., USB/PTP software trigger]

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

[Explain WHY you chose this option]

**Key Factors:**

**1. Sync Accuracy**
- [Measured or estimated jitter for chosen method]
- [How it meets REQ-SYNC-001]

**2. Electrical Safety**
- [Isolation approach — optocoupler, direct connection, etc.]
- [Why camera is protected from MCU voltage differences]

**3. Implementation Complexity**
- [Circuit complexity, number of components, housing penetrations required]

**4. Reliability**
- [Failure modes and how they're mitigated]

**Trade-offs Accepted:**
- [What you're giving up]
- [Why that's acceptable]

**Supporting Evidence:**
- Trade study: `hardware/electrical/engineering_workbook.xlsx` → Trigger Mechanism sheet

---

## Consequences

### Positive Consequences

**What This Enables:**
- Trigger circuit schematic can be drawn (feeds 04_Electrical_Design.md)
- Firmware trigger output code can be written (feeds 06_Firmware_Architecture.md)
- Housing wiring count and penetrations defined (feeds ADR-005, ADR-006)

### Negative Consequences

**Constraints Created:**
- [e.g., Wired trigger requires cable routing through housing — adds leak risk]
- [e.g., IR trigger requires line-of-sight inside housing]

**Flexibility Lost:**
- [e.g., Changing cameras may require trigger circuit redesign]

### Risks & Mitigation Strategies

| Risk | Probability | Impact | Mitigation |
|:---|:---|:---|:---|
| Jitter exceeds sync requirement | Med | High | Measure with oscilloscope, iterate circuit design |
| Trigger signal damages camera | Low | High | Use optocoupler isolation on all trigger lines |
| IR trigger affected by ambient light underwater | Med | Med | Test in tank before dive |

---

## Validation Plan

**How We'll Verify This Decision:**

- [ ] **Simultaneous Trigger Test** (`TC-SYNC-001`)
  - **Procedure:** Oscilloscope on both trigger lines, measure time delta
  - **Pass Criteria:** Delta < [TBD]µs
  - **Timeline:** Bench test before housing build

- [ ] **Isolation Test** (`TC-ELEC-001`)
  - **Procedure:** Verify no voltage backfeed from trigger circuit to camera I/O
  - **Pass Criteria:** Isolation resistance > [TBD]MΩ
  - **Timeline:** Before first camera connection

**Rollback Plan:**
If jitter fails: switch from software-timed to hardware-timer-driven trigger output on MCU.

---

## References

**Trade Study:**
- Pugh Matrix: `hardware/electrical/engineering_workbook.xlsx` → Sheet: Trigger Mechanism

**Requirements:**
- `01_Requirements.md` → REQ-SYNC-001, REQ-ELEC-001
- `04_Electrical_Design.md` → Section 3 (Trigger Circuit Design)

**Related Decisions:**
- ADR-001 (Camera Selection) — determines available trigger interface
- ADR-003 (Microcontroller) — determines GPIO voltage and timing capability
- ADR-005 (Housing Material) — wired triggers require cable penetrations

---

## Approval & Sign-Off

**Approved By:**
- [ ] Product Manager (You)
- [ ] Systems Architect (You)
- [ ] Electrical Engineer (You)

**Approval Date:** [YYYY-MM-DD]

**Next Review:** After bench sync accuracy test

---

## Update History

| Date | Change | Reason |
|:---|:---|:---|
| [YYYY-MM-DD] | Created ADR | Initialized from template |
| | | |

---

## Superseded By

This decision remains active.
