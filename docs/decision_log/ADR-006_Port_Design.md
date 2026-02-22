# ADR-006: Port Design

<!--
📚 ARCHITECTURE DECISION RECORD

Ports are the optical windows through which the cameras see the underwater world.
This is one of the most technically nuanced decisions in the system because
port geometry fundamentally changes the optical behavior of the lens.

Flat port:
- Simple to make, cheap
- Causes apparent magnification (~1.33×) and barrel distortion
- Distortion is correctable in calibration but reduces effective FOV
- Better for macro / close-up work

Dome port:
- Creates a virtual image ~100-150mm in front of port
- Eliminates refraction distortion for wide-angle lenses
- Lens must focus at virtual image distance (close focus req from ADR-002)
- More complex to fabricate and align

Reference: 03_Camera_Architecture.md Section 4 (Underwater Optics) for theory.
-->

**Status:** Proposed  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name] - Systems Architect / Mechanical Engineer / Camera Architect

**Depends On:** ADR-001 (Camera), ADR-002 (Lens), ADR-005 (Housing Material)

---

## Context

Each camera requires a port — an optically clear window sealed into the housing.
The port type (flat vs. dome) determines the effective optical geometry underwater
and must be matched to the lens selection (ADR-002). Port fabrication or sourcing
must also be compatible with the housing material and construction method (ADR-005).

**Key Requirements Driving This Decision:**
- [REQ-OPT-002]: Port must preserve image quality adequate for photogrammetry
- [REQ-OPT-003]: Port must be compatible with lens FOV and focus distance
- [REQ-MECH-005]: Port must integrate with housing and maintain IP68 seal
- [REQ-OPT-004]: Optical axis of both cameras must be parallel within [TBD]° tolerance
- [NFR-COST-004]: Port fabrication/sourcing within budget

**Critical Constraints:**
- Port inner diameter must clear lens barrel at all zoom positions (or fixed focal length)
- Port must be flat-face sealed against housing (O-ring or thread)
- Two identical ports required (one per camera)
- Dome port radius must match lens nodal point distance if dome selected

---

## Decision

[State your decision clearly once trade study is complete]

**Selected Option:** [TBD - pending ADR-001 and ADR-002 resolution]

---

## Options Considered

### Option A: [Port Type / Source]

**Description:** [e.g., Flat acrylic port, custom cut to housing spec]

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

### Option B: [Port Type / Source]

**Description:** [e.g., Dome port, commercial acrylic dome + custom mount]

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

### Option C: [Port Type / Source]

**Description:** [e.g., Flat optical glass port, precision polished]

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

**1. Optical Compatibility with Lens (ADR-002)**
- [How port type matches lens characteristics]
- [Whether distortion is acceptable or requires correction]

**2. Fabrication / Sourcing Feasibility**
- [How port is made or sourced within budget and skill range]

**3. Housing Integration**
- [How port seals into housing — threaded, O-ring face seal, etc.]

**4. Alignment Precision**
- [How optical axis alignment is achieved and maintained]

**Trade-offs Accepted:**
- [What you're giving up]
- [Why that's acceptable]

**Supporting Evidence:**
- Trade study: `hardware/electrical/engineering_workbook.xlsx` → Port Design sheet

---

## Consequences

### Positive Consequences

**What This Enables:**
- Housing CAD can be completed with port mounting geometry
- Lens calibration methodology can be finalized (flat vs. dome affects approach)
- Stereo baseline geometry is fully defined

### Negative Consequences

**Constraints Created:**
- [e.g., Flat port requires distortion correction in every calibration session]
- [e.g., Dome port requires precise alignment to lens nodal point]

**Flexibility Lost:**
- [Port geometry machined into housing — changing port type requires housing redesign]

### Risks & Mitigation Strategies

| Risk | Probability | Impact | Mitigation |
|:---|:---|:---|:---|
| Port optical axis misaligned between cameras | Med | High | Design alignment fixture into housing geometry |
| Port seal leaks under pressure | Med | High | Test hydrostatically (TC-MECH-001) before camera use |
| Dome port radius mismatched to lens | Med | Med | Calculate nodal point distance before ordering dome |

---

## Validation Plan

**How We'll Verify This Decision:**

- [ ] **Optical Quality Test** (`TC-OPT-003`)
  - **Procedure:** Photograph resolution chart through port underwater, measure MTF
  - **Pass Criteria:** Image sharpness meets [TBD] lp/mm at center and edge
  - **Timeline:** Wet test before final housing build

- [ ] **Axis Alignment Test** (`TC-OPT-004`)
  - **Procedure:** Photograph distant target with both cameras, measure convergence angle
  - **Pass Criteria:** Optical axes parallel within [TBD]°
  - **Timeline:** After housing assembly

- [ ] **Port Seal Integrity** (`TC-MECH-001` covers this)
  - Combined with housing hydrostatic pressure test

**Rollback Plan:**
If dome alignment fails: switch to flat port and add distortion correction to calibration pipeline.

---

## References

**Trade Study:**
- Pugh Matrix: `hardware/electrical/engineering_workbook.xlsx` → Sheet: Port Design

**Requirements:**
- `01_Requirements.md` → REQ-OPT-002, REQ-OPT-003, REQ-MECH-005
- `03_Camera_Architecture.md` → Section 4 (Underwater Optics)
- `05_Mechanical_Design.md` → Section 4 (Port Integration)

**Related Decisions:**
- ADR-001 (Camera Selection) — lens mount and body geometry
- ADR-002 (Lens Selection) — FOV and close focus capability
- ADR-005 (Housing Material) — port mounting and sealing method

---

## Approval & Sign-Off

**Approved By:**
- [ ] Product Manager (You)
- [ ] Systems Architect (You)
- [ ] Mechanical Engineer (You)
- [ ] Camera Architect (You)

**Approval Date:** [YYYY-MM-DD]

**Next Review:** After underwater optical quality test

---

## Update History

| Date | Change | Reason |
|:---|:---|:---|
| [YYYY-MM-DD] | Created ADR | Initialized from template |
| | | |

---

## Superseded By

This decision remains active.
