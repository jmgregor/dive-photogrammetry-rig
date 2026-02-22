# ADR-007: Battery Architecture

<!--
📚 ARCHITECTURE DECISION RECORD

The battery system must power cameras, the microcontroller, and any strobes/lights
for a full dive (typically 45-60 min). Because this is sealed underwater, there
are important safety considerations:

- Li-Ion/LiPo can vent toxic/flammable gases if punctured or overcharged
- Charging must happen outside the housing (or with careful venting design)
- Connector must be waterproof and rated for repeated mate/demate cycles
- Battery type affects housing volume and weight/buoyancy balance

Reference: 04_Electrical_Design.md Section 4 (Power Architecture)
-->

**Status:** Proposed  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name] - Systems Architect / Electrical Engineer

---

## Context

The rig operates untethered underwater for a full dive session. All subsystems
(cameras, MCU, strobes) must be powered from a sealed battery. The battery
architecture must balance energy capacity, safety, cost, housing volume impact,
and ease of charging/replacement between dives.

**Key Requirements Driving This Decision:**
- [REQ-PWR-001]: Power all subsystems for minimum [TBD] minutes continuous operation
- [REQ-PWR-002]: Charging outside housing (no in-housing charging circuit required for V1)
- [REQ-PWR-003]: Safe for sealed enclosure (no venting required under normal use)
- [REQ-PWR-004]: Replaceable/rechargeable between dive days
- [NFR-WEIGHT-002]: Battery contributes to buoyancy target (can be used as trim weight)
- [NFR-COST-005]: Battery + charging system within budget

**Critical Constraints:**
- Must fit within housing internal volume (driven by ADR-001 camera dimensions)
- Connector must be waterproof on housing exterior for charging
- No in-water charging (removed and charged at surface between dives)
- Safety: must not create explosion/fire risk in sealed housing

---

## Decision

[State your decision clearly once trade study is complete]

**Selected Option:** [TBD - pending power budget calculation and trade study]

---

## Options Considered

### Option A: [Battery Type / Configuration]

**Description:** [e.g., 18650 Li-Ion cells in custom holder, 3S1P or 3S2P]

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

### Option B: [Battery Type / Configuration]

**Description:** [e.g., LiPo pouch cell pack, custom capacity]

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

### Option C: [Battery Type / Configuration]

**Description:** [e.g., USB power bank with 5V boost converter]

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

**1. Energy Capacity vs. Size**
- [Power budget calculation result — total Wh needed]
- [How chosen option fits within housing volume]

**2. Safety in Sealed Enclosure**
- [Chemistry choice and thermal runaway risk mitigation]
- [Why chosen option is acceptable for sealed housing]

**3. Operational Convenience**
- [How battery is removed/charged between dives]
- [Connector type and durability]

**4. Weight / Buoyancy Contribution**
- [How battery mass affects overall rig buoyancy]
- [Whether battery can serve as trim ballast]

**Trade-offs Accepted:**
- [What you're giving up]
- [Why that's acceptable]

**Supporting Evidence:**
- Power budget: `hardware/electrical/engineering_workbook.xlsx` → Power Budget sheet
- Trade study: `hardware/electrical/engineering_workbook.xlsx` → Battery Architecture sheet

---

## Consequences

### Positive Consequences

**What This Enables:**
- Power distribution circuit can be designed (feeds 04_Electrical_Design.md)
- Housing internal volume allocation finalized
- Buoyancy calculation can be completed with actual battery mass

### Negative Consequences

**Constraints Created:**
- [e.g., Fixed voltage — subsystems must accept or regulate from battery voltage]
- [e.g., No hot-swap — dive ends when battery depletes]

**Flexibility Lost:**
- [e.g., Battery compartment designed for specific cell size — swap requires housing mod]

### Risks & Mitigation Strategies

| Risk | Probability | Impact | Mitigation |
|:---|:---|:---|:---|
| Battery depletes mid-dive | Low | Med | Calculate with 20% safety margin, monitor voltage if possible |
| LiPo puncture in housing (pressure) | Very Low | High | Use protected cells, avoid over-discharge, pressure test housing |
| Connector corrosion over time | Med | Med | Rinse with fresh water after each dive, inspect O-ring regularly |

---

## Validation Plan

**How We'll Verify This Decision:**

- [ ] **Runtime Test** (`TC-PWR-002`)
  - **Procedure:** Run full system at typical capture rate for [TBD] minutes
  - **Pass Criteria:** Battery voltage remains above cutoff for full dive duration
  - **Timeline:** Bench test before first dive

- [ ] **Capacity Validation** (`TC-PWR-003`)
  - **Procedure:** Discharge battery fully from full charge, measure actual Wh
  - **Pass Criteria:** Actual capacity ≥ 90% of rated capacity
  - **Timeline:** Before first use

- [ ] **Connector Integrity Test** (`TC-MECH-004`)
  - **Procedure:** Mate/demate connector 50 times, verify waterproof integrity
  - **Pass Criteria:** No continuity failures, O-ring remains seated
  - **Timeline:** Before first dive

**Rollback Plan:**
If runtime insufficient: increase cell count/capacity or reduce strobe power consumption.

---

## References

**Trade Study:**
- Power Budget: `hardware/electrical/engineering_workbook.xlsx` → Sheet: Power Budget
- Pugh Matrix: `hardware/electrical/engineering_workbook.xlsx` → Sheet: Battery Architecture

**Requirements:**
- `01_Requirements.md` → REQ-PWR-001 through REQ-PWR-004
- `04_Electrical_Design.md` → Section 4 (Power Architecture)

**Related Decisions:**
- ADR-003 (Microcontroller) — MCU current draw affects capacity requirement
- ADR-005 (Housing Material) — battery volume affects housing internal dimensions

---

## Approval & Sign-Off

**Approved By:**
- [ ] Product Manager (You)
- [ ] Systems Architect (You)
- [ ] Electrical Engineer (You)

**Approval Date:** [YYYY-MM-DD]

**Next Review:** After runtime bench test

---

## Update History

| Date | Change | Reason |
|:---|:---|:---|
| [YYYY-MM-DD] | Created ADR | Initialized from template |
| | | |

---

## Superseded By

This decision remains active.
