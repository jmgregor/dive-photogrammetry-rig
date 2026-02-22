# ADR-008: Lighting and Strobe Selection

<!--
📚 ARCHITECTURE DECISION RECORD

Underwater lighting is essential — natural light is attenuated rapidly with depth
and color shifts heavily toward blue/green. For photogrammetry specifically,
consistent, even illumination across the subject is critical for texture quality
in the 3D model.

Key considerations:
- Strobe (flash) vs. continuous LED video lights
- Sync method: optical slave (fires on pre-flash/main flash), wired, or TTL
- Color temperature and CRI for accurate texture color
- Guide number / power for subject at target distance
- Battery life impact (strobes are power hungry)
- Physical mounting on rig arms

Reference: 03_Camera_Architecture.md Section 7 (Lighting Architecture)
-->

**Status:** Proposed  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name] - Systems Architect / Camera Architect

---

## Context

At depth, natural light is insufficient and color-shifted. Consistent artificial
lighting is required for accurate color reproduction in photogrammetry textures.
The lighting system must sync with the camera shutters (ADR-004), mount on the
rig frame, and operate within the battery budget (ADR-007). Lighting choice
affects the trigger architecture, power consumption, and rig geometry.

**Key Requirements Driving This Decision:**
- [REQ-LIGHT-001]: Illuminate subject evenly at target working distance ([TBD]m)
- [REQ-LIGHT-002]: Color temperature and CRI suitable for photogrammetry texture quality
- [REQ-LIGHT-003]: Sync reliably with camera shutter (optical slave or wired)
- [REQ-LIGHT-004]: Battery life compatible with REQ-PWR-001 dive duration
- [NFR-COST-006]: Lighting system within budget
- [NFR-MOUNTS-001]: Mountable on rig ball/arm system

**Critical Constraints:**
- Must not cause backscatter (position lights wide of optical axis)
- Sync method must be compatible with ADR-001 camera and ADR-004 trigger
- Two lights minimum for symmetric, shadow-free illumination
- Must handle repeated pressure cycling to target depth

---

## Decision

[State your decision clearly once trade study is complete]

**Selected Option:** [TBD - pending trade study]

---

## Options Considered

### Option A: [Lighting Type / Model]

**Description:** [e.g., Underwater strobes with optical slave, e.g., Sea & Sea YS-D3]

**Pros:**
- [Advantage 1 — e.g., High power, short duration freezes motion]
- [Advantage 2 — e.g., Optical slave requires no wiring modification]
- [Advantage 3]

**Cons:**
- [Limitation 1 — e.g., Expensive]
- [Limitation 2 — e.g., Recycle time limits capture rate]

**Cost:** $[Amount] per unit (×2)

**Trade Study Score:** [Score] / 100

**Reference:** [Link]

---

### Option B: [Lighting Type / Model]

**Description:** [e.g., Continuous LED video lights, e.g., BigBlue or Kraken]

**Pros:**
- [Advantage 1 — e.g., No sync required, always on]
- [Advantage 2 — e.g., Cheaper than strobes]

**Cons:**
- [Limitation 1 — e.g., High continuous power draw — shorter dive time]
- [Limitation 2 — e.g., Heat management in housing]

**Cost:** $[Amount] per unit (×2)

**Trade Study Score:** [Score] / 100

**Reference:** [Link]

---

### Option C: [Lighting Type / Model]

**Description:** [e.g., DIY strobe with optical slave trigger]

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

**1. Sync Compatibility**
- [How lighting syncs with camera shutter — optical slave pre-flash suppression, wired, etc.]
- [Compatibility with ADR-004 trigger mechanism]

**2. Power vs. Coverage**
- [Whether output is sufficient at target working distance]
- [Beam angle and coverage for subject size]

**3. Power Consumption**
- [How lighting affects battery runtime calculation (ADR-007)]

**4. Backscatter Mitigation**
- [How light positioning on rig arms keeps lights off optical axis]

**Trade-offs Accepted:**
- [What you're giving up]
- [Why that's acceptable]

**Supporting Evidence:**
- Trade study: `hardware/electrical/engineering_workbook.xlsx` → Lighting Selection sheet
- Power budget: updated in Power Budget sheet with lighting draw

---

## Consequences

### Positive Consequences

**What This Enables:**
- Rig arm geometry and mounting can be finalized (feeds 05_Mechanical_Design.md)
- Power budget can be completed (feeds ADR-007 validation)
- Trigger architecture confirmed complete (ADR-004 + lighting sync defined)

### Negative Consequences

**Constraints Created:**
- [e.g., Optical slave requires camera to emit pre-flash — verify ADR-001 camera behavior]
- [e.g., Strobe recycle time sets maximum capture rate]

**Flexibility Lost:**
- [e.g., Rig arm spacing designed for this light body size]

### Risks & Mitigation Strategies

| Risk | Probability | Impact | Mitigation |
|:---|:---|:---|:---|
| Optical slave fires on pre-flash instead of main flash | Med | High | Test sync behavior in controlled environment before dive |
| Backscatter degrades image quality | Med | Med | Adjust arm length/angle in pool test, document optimal position |
| Lights insufficient power at max working distance | Med | Med | Validate with test shoot at target distance before reef dive |

---

## Validation Plan

**How We'll Verify This Decision:**

- [ ] **Sync Accuracy Test** (`TC-LIGHT-001`)
  - **Procedure:** Photograph fast-moving subject, verify strobe fires at correct moment
  - **Pass Criteria:** No ghost images, consistent exposure across burst
  - **Timeline:** Pool test before first reef dive

- [ ] **Backscatter Assessment** (`TC-LIGHT-002`)
  - **Procedure:** Photograph in turbid water with lights at various arm positions
  - **Pass Criteria:** No significant backscatter in frame center
  - **Timeline:** Pool test before first reef dive

- [ ] **Battery Runtime with Lighting** (`TC-PWR-004`)
  - **Procedure:** Run full system including lights for target dive duration
  - **Pass Criteria:** Battery remains above cutoff for full dive
  - **Timeline:** Bench test before first dive

**Rollback Plan:**
If optical slave misfires: switch to wired sync or manual pre-flash suppression mode.

---

## References

**Trade Study:**
- Pugh Matrix: `hardware/electrical/engineering_workbook.xlsx` → Sheet: Lighting Selection
- Power Budget: `hardware/electrical/engineering_workbook.xlsx` → Sheet: Power Budget

**Requirements:**
- `01_Requirements.md` → REQ-LIGHT-001 through REQ-LIGHT-004
- `03_Camera_Architecture.md` → Section 7 (Lighting Architecture)

**Related Decisions:**
- ADR-001 (Camera Selection) — camera pre-flash behavior affects optical slave sync
- ADR-004 (Trigger Mechanism) — wired sync option integrates with trigger circuit
- ADR-007 (Battery Architecture) — lighting power draw affects capacity requirement

---

## Approval & Sign-Off

**Approved By:**
- [ ] Product Manager (You)
- [ ] Systems Architect (You)
- [ ] Camera Architect (You)

**Approval Date:** [YYYY-MM-DD]

**Next Review:** After pool sync and backscatter test

---

## Update History

| Date | Change | Reason |
|:---|:---|:---|
| [YYYY-MM-DD] | Created ADR | Initialized from template |
| | | |

---

## Superseded By

This decision remains active.
