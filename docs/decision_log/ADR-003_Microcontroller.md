# ADR-003: Microcontroller Selection

<!--
📚 ARCHITECTURE DECISION RECORD

The microcontroller is the brain of the trigger/control subsystem. It must:
- Generate precise timing pulses to fire both cameras simultaneously
- Interface with the user (buttons, status LED, display)
- Log trigger events with timestamps for software pipeline correlation
- Optionally manage strobe/lighting sync

This is your primary electrical engineering learning area — understanding
GPIO, timers, interrupts, and UART/USB will happen here.

Reference: 04_Electrical_Design.md and 06_Firmware_Architecture.md
-->

**Status:** Proposed  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name] - Systems Architect / Firmware Engineer

---

## Context

The control subsystem requires a microcontroller capable of generating
deterministic timing pulses for camera synchronization, logging events,
and providing a user interface. Given this is a learning project with
electrical engineering as the primary growth area, development ecosystem
and community support are important evaluation criteria alongside
technical capability.

**Key Requirements Driving This Decision:**
- [REQ-CTRL-001]: Generate simultaneous trigger pulse to both cameras (jitter < [TBD]µs)
- [REQ-CTRL-002]: Log trigger sequence numbers and timestamps
- [REQ-CTRL-003]: User interface (start/stop, status feedback)
- [REQ-CTRL-004]: Battery-powered operation at depth
- [NFR-DEV-001]: Learnable platform with strong community and documentation

**Critical Constraints:**
- Must operate reliably in waterproof enclosure (no active cooling needed)
- Low power preferred (battery-based system)
- Must interface with camera trigger circuit (voltage compatibility, ADR-004)
- Development environment must run on Windows

---

## Decision

[State your decision clearly once trade study is complete]

**Selected Option:** [TBD - pending trade study]

---

## Options Considered

### Option A: [MCU Platform]

**Description:** [e.g., Arduino Nano, RP2040, ESP32, STM32, etc.]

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

### Option B: [MCU Platform]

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

### Option C: [MCU Platform]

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

[Explain WHY you chose this option]

**Key Factors:**

**1. Timing Precision**
- [How the MCU achieves deterministic trigger output]
- [Timer resolution, interrupt latency specs]

**2. Development Ecosystem**
- [IDE, libraries, community, documentation quality]
- [Relevance to learning goals]

**3. Power Characteristics**
- [Sleep modes, active current draw, battery life estimates]

**4. I/O Compatibility**
- [GPIO voltage levels vs. camera trigger requirements from ADR-004]

**Trade-offs Accepted:**
- [What you're giving up]
- [Why that's acceptable]

**Supporting Evidence:**
- Trade study: `hardware/electrical/engineering_workbook.xlsx` → MCU Selection sheet

---

## Consequences

### Positive Consequences

**What This Enables:**
- Firmware architecture can be defined (feeds 06_Firmware_Architecture.md)
- Trigger circuit design finalized (feeds ADR-004)
- Power budget can be calculated for this subsystem

### Negative Consequences

**Constraints Created:**
- [e.g., Platform-specific firmware — not portable to other MCU]
- [e.g., Toolchain locked to specific IDE]

**Flexibility Lost:**
- [MCU swap requires firmware rewrite]

### Risks & Mitigation Strategies

| Risk | Probability | Impact | Mitigation |
|:---|:---|:---|:---|
| Trigger jitter exceeds requirement | Med | High | Validate with oscilloscope before housing integration |
| Supply chain / availability issues | Low | Med | Identify secondary supplier or pin-compatible alternative |
| Learning curve too steep | Med | Med | Start with simpler firmware, iterate complexity |

---

## Validation Plan

**How We'll Verify This Decision:**

- [ ] **Trigger Jitter Measurement** (`TC-FW-001`)
  - **Procedure:** Measure time between dual trigger pulses with oscilloscope
  - **Pass Criteria:** Jitter < [TBD]µs (from REQ-SYNC-001 analysis)
  - **Timeline:** Bench test before housing integration

- [ ] **Power Consumption Test** (`TC-PWR-001`)
  - **Procedure:** Measure active and sleep current, estimate battery life
  - **Pass Criteria:** Battery life > [TBD] hours per dive day
  - **Timeline:** Prototype phase

**Rollback Plan:**
If jitter fails: evaluate hardware timer vs. interrupt approach, or switch MCU platform.

---

## References

**Trade Study:**
- Pugh Matrix: `hardware/electrical/engineering_workbook.xlsx` → Sheet: MCU Selection

**Requirements:**
- `01_Requirements.md` → REQ-CTRL-001 through REQ-CTRL-004
- `04_Electrical_Design.md` → Control subsystem requirements
- `06_Firmware_Architecture.md` → Firmware requirements

**Related Decisions:**
- ADR-004 (Trigger Mechanism) — MCU GPIO must drive trigger circuit
- ADR-007 (Battery Architecture) — MCU power draw affects battery sizing

---

## Approval & Sign-Off

**Approved By:**
- [ ] Product Manager (You)
- [ ] Systems Architect (You)
- [ ] Firmware Engineer (You)

**Approval Date:** [YYYY-MM-DD]

**Next Review:** After trigger jitter bench test

---

## Update History

| Date | Change | Reason |
|:---|:---|:---|
| [YYYY-MM-DD] | Created ADR | Initialized from template |
| | | |

---

## Superseded By

This decision remains active.
