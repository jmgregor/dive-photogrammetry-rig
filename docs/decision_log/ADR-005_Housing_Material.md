# ADR-005: Housing Material

<!--
📚 ARCHITECTURE DECISION RECORD

The housing must protect all electronics and cameras at depth while
allowing optical access through ports. This is a safety-critical decision —
a flooded housing destroys cameras and potentially the MCU/battery.

Key considerations:
- IP68 / pressure rating at target depth (40m max = ~5 bar)
- Fabrication method: 3D print vs. CNC machined aluminum vs. commercial
- O-ring vs. other sealing approaches
- Buoyancy impact (dense material = negative buoyancy)
- Serviceable design (can be opened/reassembled repeatedly)

Reference: 05_Mechanical_Design.md for full housing design requirements.
-->

**Status:** Proposed  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name] - Systems Architect / Mechanical Engineer

---

## Context

The housing must survive repeated dives to 40m depth while maintaining a
watertight seal around cameras, ports, and electronics. The housing geometry
is driven by camera body dimensions (ADR-001) and port selection (ADR-006).
Material choice affects weight, buoyancy, machinability, cost, and
O-ring seal reliability.

**Key Requirements Driving This Decision:**
- [REQ-MECH-001]: Pressure rated to minimum [TBD]m depth (target 40m + safety margin)
- [REQ-MECH-002]: O-ring sealed, inspectable and re-sealable in field
- [REQ-MECH-003]: Accommodate camera body dimensions from ADR-001
- [REQ-MECH-004]: Accommodate port geometry from ADR-006
- [NFR-WEIGHT-001]: Rig total weight/buoyancy within diver-manageable range
- [NFR-COST-003]: Housing fabrication within budget

**Critical Constraints:**
- Must pass pressure test before first use with cameras inside
- O-ring groove dimensions must match standard O-ring sizes
- Must allow camera servicing access (battery swap, SD card)

---

## Decision

[State your decision clearly once trade study is complete]

**Selected Option:** [TBD - pending trade study and prototype testing]

---

## Options Considered

### Option A: [Material / Method]

**Description:** [e.g., FDM 3D printed PETG with O-ring grooves]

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

### Option B: [Material / Method]

**Description:** [e.g., CNC machined 6061 aluminum]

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

### Option C: [Material / Method]

**Description:** [e.g., Modified commercial housing (e.g., Pelican, Ikelite)]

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

**1. Pressure / Seal Reliability**
- [How material and construction method achieves depth rating]
- [O-ring groove tolerance and sealing approach]

**2. Fabrication Feasibility**
- [What tools/services are required, what's in budget and skill range]

**3. Buoyancy Impact**
- [Material density and how it affects overall rig buoyancy]
- [Whether trim weights are needed]

**4. Repairability**
- [Can O-rings be replaced in field? Can housing be re-machined?]

**Trade-offs Accepted:**
- [What you're giving up]
- [Why that's acceptable for V1.0]

**Supporting Evidence:**
- Trade study: `hardware/electrical/engineering_workbook.xlsx` → Housing Material sheet
- [Links to community builds, pressure test data, material specs]

---

## Consequences

### Positive Consequences

**What This Enables:**
- Mechanical design can begin (feeds 05_Mechanical_Design.md Section 3)
- Port mounting geometry can be finalized (feeds ADR-006)
- Buoyancy calculation can be completed
- Housing CAD model can be started

### Negative Consequences

**Constraints Created:**
- [e.g., 3D print tolerances require O-ring groove to be post-machined or carefully calibrated]
- [e.g., Aluminum requires access to CNC service — adds lead time and cost]

**Flexibility Lost:**
- [e.g., Housing design tied to ADR-001 camera dimensions — camera change = housing redesign]

### Risks & Mitigation Strategies

| Risk | Probability | Impact | Mitigation |
|:---|:---|:---|:---|
| Housing leaks on first dive | Med | High | Pressure test to 1.5× target depth before using cameras |
| O-ring seal fails after repeated use | Med | Med | Inspect and replace O-rings per maintenance schedule |
| 3D print layer delamination under pressure | Med | High | Test printed samples hydrostatically before full build |

---

## Validation Plan

**How We'll Verify This Decision:**

- [ ] **Hydrostatic Pressure Test** (`TC-MECH-001`)
  - **Procedure:** Seal housing empty, submerge to 1.5× target depth, hold for 30 min
  - **Pass Criteria:** No leakage, no deformation
  - **Timeline:** Before installing any electronics

- [ ] **Repeated Seal Test** (`TC-MECH-002`)
  - **Procedure:** Open/close housing 20 times, pressure test after
  - **Pass Criteria:** No degradation in seal integrity
  - **Timeline:** Before first dive with cameras

- [ ] **Buoyancy Test** (`TC-MECH-003`)
  - **Procedure:** Assemble full rig, measure buoyancy in water
  - **Pass Criteria:** Slightly negative or neutral (diver-controllable)
  - **Timeline:** Pool test before open water

**Rollback Plan:**
If pressure test fails: evaluate gasket design changes, alternative material, or commercial housing.

---

## References

**Trade Study:**
- Pugh Matrix: `hardware/electrical/engineering_workbook.xlsx` → Sheet: Housing Material

**Requirements:**
- `01_Requirements.md` → REQ-MECH-001 through REQ-MECH-004
- `05_Mechanical_Design.md` → Full housing design specification

**Related Decisions:**
- ADR-001 (Camera Selection) — camera body dimensions drive housing envelope
- ADR-006 (Port Design) — port mounting geometry integrated into housing
- ADR-007 (Battery Architecture) — battery size/shape affects internal volume

---

## Approval & Sign-Off

**Approved By:**
- [ ] Product Manager (You)
- [ ] Systems Architect (You)
- [ ] Mechanical Engineer (You)

**Approval Date:** [YYYY-MM-DD]

**Next Review:** After hydrostatic pressure test

---

## Update History

| Date | Change | Reason |
|:---|:---|:---|
| [YYYY-MM-DD] | Created ADR | Initialized from template |
| | | |

---

## Superseded By

This decision remains active.
