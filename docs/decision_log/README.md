# Decision Log

This folder contains Architecture Decision Records (ADRs) - formal documentation of all major architectural decisions made during the project.

---

## What Are ADRs?

**Architecture Decision Records** document:
- What major choices you made
- WHY you made them
- What alternatives you considered
- What trade-offs you're accepting

**Purpose:** Create an audit trail of your engineering thinking.

---

## When to Write an ADR

Create an ADR for any decision that:
- Affects system architecture (cameras, housing, trigger mechanism)
- Impacts multiple subsystems (power architecture, waterproofing strategy)
- Is expensive to change later (materials, fabrication approach)
- Involves significant trade-offs (cost vs performance, complexity vs reliability)

**Rule of thumb:** If you spent >2 hours researching alternatives, write an ADR.

---

## How to Create an ADR

### Step 1: Copy the Template
```bash
cp ADR-TEMPLATE.md ADR-001_Camera_Selection.md
```

### Step 2: Conduct Trade Study
- Research alternatives in `/research/`
- Create Pugh matrix in `hardware/electrical/engineering_workbook.xlsx`
- Score options objectively

### Step 3: Fill in the ADR
- Follow the template structure
- Read the inline learning comments
- Reference your trade study data
- Be honest about trade-offs and risks

### Step 4: Update Architecture Document
- Add summary to `02_System_Architecture.md`
- Link to full ADR

### Step 5: Commit to Git
```bash
git add docs/decision_log/ADR-001_Camera_Selection.md
git commit -m "ADR-001: Select Sony RX0 II cameras"
```

---

## ADR Naming Convention

Format: `ADR-###_Decision_Title.md`

Examples:
- `ADR-001_Camera_Selection.md`
- `ADR-002_Lens_Selection.md`
- `ADR-003_Microcontroller_Selection.md`
- `ADR-004_Trigger_Mechanism.md`
- `ADR-005_Housing_Material.md`

**Numbering:** Sequential, starting from 001. Never reuse numbers.

---

## ADR Lifecycle

### 1. Proposed
Initial draft, decision not finalized

### 2. Accepted
Trade study complete, decision approved, moving forward

### 3. Rejected
Evaluated but decided NOT to pursue this option

### 4. Superseded
Was accepted, but later replaced by newer ADR

**Important:** Never delete old ADRs! Change status to "Superseded by ADR-XXX"

---

## Current ADRs

| ID | Title | Status | Date | Decision |
|:---|:---|:---|:---|:---|
| ADR-001 | Camera Selection | Proposed | TBD | [TBD] |
| ADR-002 | Lens Selection | Proposed | TBD | [TBD] |
| ADR-003 | Microcontroller Selection | Proposed | TBD | [TBD] |
| ADR-004 | Trigger Mechanism | Proposed | TBD | [TBD] |
| ADR-005 | Housing Material | Proposed | TBD | [TBD] |
| ADR-006 | Port Design | Proposed | TBD | [TBD] |
| ADR-007 | Battery Architecture | Proposed | TBD | [TBD] |

**Update this table as you create/finalize ADRs!**

---

## ADR Dependencies

Some decisions depend on others:

```
ADR-001 (Camera) 
    ↓ (drives lens mount type)
ADR-002 (Lens)
    ↓ (drives port size)
ADR-006 (Port Design)

ADR-003 (Microcontroller)
    ↓ (drives trigger signal type)
ADR-004 (Trigger Mechanism)

ADR-005 (Housing Material)
    ↓ (affects buoyancy, drives ballast)
ADR-007 (Battery Architecture)
```

**Start with foundational decisions** (cameras, housing approach) before dependent ones.

---

## Tips for Writing Good ADRs

### ✅ DO:
- Write contemporaneously (when you decide, not later)
- Be thorough but concise
- Reference objective data (trade studies, test results)
- Acknowledge trade-offs honestly
- Make it understandable to others (or future you)

### ❌ DON'T:
- Write ADRs after-the-fact to justify existing work
- Hide negative consequences
- Make decisions on gut feel alone
- Delete or heavily modify ADRs after acceptance
- Write without doing a trade study first

---

## Example: Good vs Bad ADR

### ❌ Bad ADR
```
# ADR-001: Camera Selection
Decision: Use GoPros because they're popular.
```

### ✅ Good ADR
```
# ADR-001: Camera Selection

Context: Need cameras with <5ms sync (REQ-SYNC-001) and >12MP (REQ-IMG-001)...

Options Considered:
- Sony RX0 II: 82/100 (trade study score)
- GoPro Hero 12: 54/100
- Canon R50: 68/100

Decision: Sony RX0 II

Rationale: 
- Only option with reliable hardware sync via multi-terminal
- 1-inch sensor adequate for underwater photogrammetry
- Cost within budget at $1400 for pair
- See engineering_workbook.xlsx for detailed scoring

Consequences:
- Positive: Reliable sync, proven underwater
- Negative: Fixed lens limits flexibility
- Risks: 15MP may be marginal → mitigate with early testing

Validation:
- TC-SYNC-001: Sync timing test <5ms
- TC-IMG-005: Underwater capture test
```

---

## Portfolio Value

**ADRs demonstrate senior engineering skills:**
- Systematic evaluation of alternatives
- Objective decision-making (Pugh matrices)
- Risk assessment and mitigation
- Evidence-based engineering

In interviews, you can reference your ADRs as proof of engineering rigor!

---

## Questions?

See the inline comments in `ADR-TEMPLATE.md` for detailed guidance on each section.
