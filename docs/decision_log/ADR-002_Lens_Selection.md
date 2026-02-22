# ADR-002: Lens Selection

<!--
📚 ARCHITECTURE DECISION RECORD

Lens selection depends on ADR-001 (Camera Selection) being complete first —
the lens must be compatible with the selected camera mount.

Key considerations unique to underwater optics:
- Flat ports cause refraction distortion (apparent FOV narrows, barrel distortion)
- Dome ports create a virtual image ~100-150mm in front of port (close focus required)
- Lens must be rectilinear (not fisheye) for photogrammetry accuracy
- Fixed focal length preferred over zoom (consistent calibration)

Reference: 03_Camera_Architecture.md Section 3 for detailed optical analysis.
-->

**Status:** Proposed  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name] - Systems Architect / Camera Architect

**Depends On:** ADR-001 (Camera Selection) — must be resolved first

---

## Context

The lens determines field of view, depth of field, and optical quality of the
stereo image pair. For underwater photogrammetry, the lens interacts with the
port optics (flat or dome) to define the effective imaging geometry. A poor lens
choice can introduce distortion that degrades 3D reconstruction accuracy even
with perfect calibration.

**Key Requirements Driving This Decision:**
- [REQ-IMG-003]: Field of view appropriate for target subject size at operating distance
- [REQ-IMG-004]: Depth of field covers min/max subject distance
- [REQ-OPT-001]: Rectilinear distortion profile compatible with photogrammetry
- [REQ-OPT-002]: Compatible with selected port type (flat or dome)
- [NFR-COST-002]: Lens cost within budget

**Critical Constraints:**
- Must be compatible with ADR-001 camera mount
- Fixed focal length strongly preferred (zoom introduces calibration instability)
- Must achieve focus at virtual image distance if dome port selected (ADR-006)
- Two copies required (one per camera)

---

## Decision

[State your decision clearly once trade study is complete]

**Selected Option:** [TBD - pending ADR-001 and trade study]

---

## Options Considered

### Option A: [Lens Model]

**Description:** [Focal length, aperture, mount]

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

### Option B: [Lens Model]

**Description:** [Focal length, aperture, mount]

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

### Option C: [Lens Model]

**Description:** [Focal length, aperture, mount]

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

**1. Underwater Optical Behavior**
- [How the lens interacts with chosen port type]
- [Effective FOV underwater vs. in-air spec]

**2. Distortion Profile**
- [How rectilinear distortion is characterized and correctable]

**3. Close Focus Capability**
- [Whether lens can achieve focus at dome port virtual image distance]

**4. Consistency & Calibration Stability**
- [Fixed vs. zoom considerations]

**Trade-offs Accepted:**
- [What you're giving up]
- [Why that's acceptable]

**Supporting Evidence:**
- Trade study: `hardware/electrical/engineering_workbook.xlsx` → Lens Selection sheet

---

## Consequences

### Positive Consequences

**What This Enables:**
- Defined effective FOV for stereo baseline calculation
- Port selection confirmed (feeds ADR-006)
- Calibration approach defined (feeds 03_Camera_Architecture.md Section 5)

### Negative Consequences

**Constraints Created:**
- [e.g., Fixed focal length — cannot adjust FOV in field]
- [e.g., Close focus requirement constrains dome port diameter]

**Flexibility Lost:**
- [Focal length change requires re-calibration and potentially new port]

### Risks & Mitigation Strategies

| Risk | Probability | Impact | Mitigation |
|:---|:---|:---|:---|
| Dome port virtual image too close for lens to focus | Med | High | Verify min focus distance vs. virtual image distance before ordering port |
| Distortion too high for accurate reconstruction | Low | High | Validate with calibration target in Metashape before rig build |
| Lens copy variation between two units | Low | Med | Calibrate each camera independently |

---

## Validation Plan

**How We'll Verify This Decision:**

- [ ] **Underwater Distortion Test** (`TC-OPT-001`)
  - **Procedure:** Photograph checkerboard through port underwater, measure distortion
  - **Pass Criteria:** Distortion correctable to <[TBD]px residual in calibration
  - **Timeline:** Wet test before housing final build

- [ ] **FOV Verification** (`TC-OPT-002`)
  - **Procedure:** Measure effective horizontal FOV at target operating distance
  - **Pass Criteria:** FOV covers [TBD]cm at [TBD]m distance
  - **Timeline:** Early bench test (in-air approximation)

**Rollback Plan:**
If distortion is unacceptable: evaluate alternate focal length or port type.

---

## References

**Trade Study:**
- Pugh Matrix: `hardware/electrical/engineering_workbook.xlsx` → Sheet: Lens Selection

**Requirements:**
- `01_Requirements.md` → REQ-IMG-003, REQ-IMG-004, REQ-OPT-001
- `03_Camera_Architecture.md` → Section 3 (Optics), Section 4 (Underwater Optics)

**Related Decisions:**
- ADR-001 (Camera Selection) — determines mount compatibility
- ADR-006 (Port Design) — dome vs. flat port affects close focus requirement

---

## Approval & Sign-Off

**Approved By:**
- [ ] Product Manager (You)
- [ ] Systems Architect (You)
- [ ] Camera Architect (You)

**Approval Date:** [YYYY-MM-DD]

**Next Review:** After underwater distortion validation

---

## Update History

| Date | Change | Reason |
|:---|:---|:---|
| [YYYY-MM-DD] | Created ADR | Initialized from template |
| | | |

---

## Superseded By

This decision remains active.
