# AI Context Synchronization Document

**Location:** `/project-meta/AI_SYNC.md` (moved from root for cleaner organization)  
**Project:** Underwater Photogrammetry Rig  
**Last Updated:** 2026-02-22  
**Purpose:** Bring AI assistants (Claude, Gemini, etc.) up to speed on current project state

---

## 🎯 CRITICAL CONTEXT: Where We Are

**Current Phase:** Phase 0 - Project Definition  
**Status:** Full documentation framework complete — ready to fill in

### What Has Been Done ✅
1. Repository structure established (`/docs`, `/hardware`, `/firmware`, `/software`)
2. Core documentation templates created with **inline learning comments**:
   - `docs/00_Context.md` (~420 lines) - Project vision, competitive analysis
   - `docs/01_Requirements.md` (~900 lines) - Product requirements with examples
   - `docs/02_System_Architecture.md` (~1,200 lines) - System design framework
3. Subsystem document templates created (03–07):
   - `docs/03_Camera_Architecture.md` (~1,173 lines)
   - `docs/04_Electrical_Design.md` (~1,346 lines)
   - `docs/05_Mechanical_Design.md` (~1,204 lines)
   - `docs/06_Firmware_Architecture.md` (~1,167 lines)
   - `docs/07_Software_Pipeline.md` (~1,122 lines)
4. Stub documents created (08–10), explicitly blocked pending build:
   - `docs/08_Operations_Manual.md` - blocked until rig built and first dive done
   - `docs/09_Test_Plan.md` - blocked until all ADRs accepted (seeds from ADR validation plans pre-populated)
   - `docs/10_Build_Guide.md` - blocked until detailed design complete
5. Decision log fully initialized:
   - `ADR-TEMPLATE.md` and `README.md`
   - **ADR-001 through ADR-008** all created with project-specific context
6. Git configured (`.gitignore` protects `/data` from commits)
7. Project meta files organized in `/project-meta/` folder

### What Has NOT Been Done ❌
**⚠️ CRITICAL: NO COMPONENT DECISIONS HAVE BEEN MADE**

- ❌ No cameras selected
- ❌ No lens selected
- ❌ No trigger mechanism chosen
- ❌ No microcontroller selected
- ❌ No housing design approach decided
- ❌ No port design decided
- ❌ No power architecture defined
- ❌ No lighting / strobe selected
- ❌ No software pipeline defined
- ❌ Engineering workbook (Excel trade studies) not yet created
- ❌ Research folder files are placeholders — no actual research conducted yet

**Any examples in documents (Sony RX0, Arduino, GoPro, etc.) are PLACEHOLDERS for illustration only!**

---

## 👤 User Profile & Project Goals

### Who Is the User?
**Name:** Jared  
**Background:**
- Photography expertise (managing 30,000+ photo collection)
- Python development experience
- System administration background
- Diving experience (Pacific Northwest waters)
- Camera engineering and optics knowledge ⭐
- Computer vision experience ⭐

**Learning Goals:**
This is a **multi-hat learning project** to develop skills in:
- Camera architecture (building on existing strength)
- **Electrical engineering** 🎯 (PRIMARY LEARNING AREA - new to user)
- Firmware development (embedded systems)
- Mechanical design (waterproofing, CAD)
- Systems engineering methodology (requirements → architecture → build)

**Project Motivation:**
- Document Seattle-area dive sites with 3D models
- Build portfolio-quality engineering project
- Learn professional engineering practices
- Create open-source contribution

---

## 📋 Current Project State

### Documentation Philosophy
**"Docs as Code" with Inline Learning Workbooks**

All templates include extensive inline comments (HTML `<!-- -->` format) that:
- 📚 Explain WHY each section exists
- 💡 Provide practical tips
- ⚠️ Warn about common mistakes
- Show examples of good vs bad approaches

**Purpose:** User learns professional engineering documentation AS they fill in the templates.

### Repository Structure
```
/dive-photogrammetry-rig
├── /docs                          ← Templates with inline learning
│   ├── 00_Context.md              ← Project vision (TEMPLATE - needs filling)
│   ├── 01_Requirements.md         ← PRD (TEMPLATE - needs filling)
│   ├── 02_System_Architecture.md  ← System design (fill after ADRs)
│   ├── 03_Camera_Architecture.md  ← Camera subsystem (fill after ADR-001, 002)
│   ├── 04_Electrical_Design.md    ← Electrical (fill after ADR-003, 004, 007)
│   ├── 05_Mechanical_Design.md    ← Mechanical (fill after ADR-005, 006)
│   ├── 06_Firmware_Architecture.md← Firmware (fill after ADR-003)
│   ├── 07_Software_Pipeline.md    ← Software (fill after ADR-001)
│   ├── 08_Operations_Manual.md    ← STUB - blocked until rig built
│   ├── 09_Test_Plan.md            ← STUB - blocked until ADRs accepted
│   ├── 10_Build_Guide.md          ← STUB - blocked until design complete
│   └── /decision_log              ← Architecture Decision Records
│       ├── ADR-TEMPLATE.md        ← Template for creating ADRs
│       ├── README.md              ← How to use decision log
│       ├── ADR-001_Camera_Selection.md
│       ├── ADR-002_Lens_Selection.md
│       ├── ADR-003_Microcontroller.md
│       ├── ADR-004_Trigger_Mechanism.md
│       ├── ADR-005_Housing_Material.md
│       ├── ADR-006_Port_Design.md
│       ├── ADR-007_Battery_Architecture.md
│       └── ADR-008_Lighting_Strobe_Selection.md
│
├── /hardware                ← Design files (when created)
│   ├── /mechanical
│   └── /electrical
│       └── engineering_workbook.xlsx  ← TO BE CREATED (trade studies, BOM)
│
├── /firmware                ← Code (when components selected)
│   └── README.md (placeholder)
│
├── /software                ← Processing pipeline (when defined)
│   └── README.md (placeholder)
│
├── /research                ← User's research notes (ALL PLACEHOLDERS - empty)
│   ├── camera_selection.md  ← Placeholder — no research yet
│   └── strobe_research.md   ← Placeholder — no research yet
│
├── /project-meta            ← Project management & AI context
│   ├── AI_SYNC.md           ← THIS DOCUMENT
│   ├── PROJECT_STATUS.md    ← Current status tracker
│   ├── QUICKSTART.md        ← How to get started
│   ├── TEMPLATE_GUIDE.md    ← Guide to using templates
│   └── SESSION_SUMMARY.md   ← Latest session notes
│
├── /data                    ← LOCAL ONLY (gitignored)
│
├── README.md                ← Project overview
└── LICENSE                  ← MIT License
```

---

## 🚨 CRITICAL RULES FOR AI ASSISTANTS

### 1. NO PREMATURE DECISIONS
**DO NOT:**
- Suggest specific cameras/sensors/components
- Write firmware code
- Design circuits
- Create CAD files
- Assume any component selections

**INSTEAD:**
- Help user define requirements
- Guide trade study methodology
- Explain options and trade-offs
- Teach engineering principles
- Review filled-in documentation

### 2. EVERYTHING IS [TBD] UNTIL DOCUMENTED
If a requirement says `[TBD]`, it means:
- User hasn't researched this yet
- A trade study is needed
- Don't assume a value

**When encountering [TBD]:**
- Explain how to research the answer
- Suggest trade study criteria
- Point to relevant sections in templates
- Don't just fill in with a guess!

### 3. TEMPLATES ARE TEACHING TOOLS
The inline comments in templates are part of the learning experience.

**When user asks for help:**
- Reference the learning comments in templates
- Explain concepts from engineering perspective
- Use industry terminology with definitions
- Connect to real-world practices

### 4. PROCESS OVER PRODUCT
User is learning **systems engineering methodology**, not just building a rig.

**Emphasis:**
- Requirements before architecture
- Trade studies before decisions
- Documentation before implementation
- Analysis before building

---

## 📖 Document Summaries

### `00_Context.md` - Project Context
**Purpose:** "One-pager" executive summary  
**Status:** Template only, needs user to fill in  
**Key Sections:**
- Executive Summary (write last!)
- Problem Statement (why this project?)
- Proposed Solution (high-level approach)
- Success Metrics (KPIs)
- Competitive Analysis (what else exists?)
- Project Scope (in/out of scope)
- Risk Assessment
- Learning Objectives ⭐ (unique to this project)

**Inline Learning:** ~100+ comment blocks explaining professional PM practices

---

### `01_Requirements.md` - Product Requirements Document
**Purpose:** Define WHAT system must do (not HOW)  
**Status:** Template with examples, needs user to fill in actual requirements  
**Key Sections:**
- User Personas (different "hats" user will wear)
- Use Cases (how system will be used)
- Functional Requirements (SHALL statements)
  - Imaging, Sync, Mechanical, Power, UI, Software
- Non-Functional Requirements (performance, reliability, cost)
- Requirements Traceability Matrix
- Open Questions & Trade Studies ⭐
- MoSCoW Prioritization (Must/Should/Could/Won't Have)

**Critical Open Questions Identified:**
- Q-001: Camera sync accuracy requirement (needs literature review + testing)
- Q-002: Optimal sensor size/resolution (needs trade study)
- Q-003: Can 3D printed housing achieve IP68? (needs prototyping)

**Inline Learning:** ~200+ comment blocks explaining requirements engineering

---

### `02_System_Architecture.md` - System Architecture Document
**Purpose:** Define HOW subsystems connect and work together  
**Status:** Template with framework, needs component selections  
**Key Sections:**
- System Decomposition (subsystems: Imaging, Control, Mechanical, Power)
- Architecture Decision Records (ADRs) ⭐⭐⭐
- Interface Control Documents (ICDs) between subsystems
- Theory of Operation (end-to-end workflow)
- Data Flow Architecture
- Design Validation Plan

**Inline Learning:** ~250+ comment blocks explaining architecture practices

**⚠️ Fill this in AFTER ADRs are accepted — it consolidates the decisions.**

---

### Subsystem Documents (03–07)
**Status:** Full templates created, all content [TBD] pending ADR decisions  
- `03_Camera_Architecture.md` — fill after ADR-001, ADR-002 accepted
- `04_Electrical_Design.md` — fill after ADR-003, ADR-004, ADR-007 accepted
- `05_Mechanical_Design.md` — fill after ADR-005, ADR-006 accepted
- `06_Firmware_Architecture.md` — fill after ADR-003 accepted
- `07_Software_Pipeline.md` — fill after ADR-001 accepted

---

### Stub Documents (08–10)
**Status:** Placeholder stubs — structure defined, content blocked  
- `08_Operations_Manual.md` — blocked until rig is built and first dives completed
- `09_Test_Plan.md` — blocked until all ADRs accepted; ADR validation plans pre-seeded as TC-XXX
- `10_Build_Guide.md` — blocked until detailed design complete and build begins

---

### `/docs/decision_log/` - Architecture Decision Records
**Purpose:** Individual ADR files for each major decision  
**Status:** All 8 ADRs initialized with project-specific context, awaiting trade studies  
**Files:**
- `ADR-TEMPLATE.md` - Master template
- `README.md` - How to use the decision log
- `ADR-001_Camera_Selection.md` — Status: Proposed
- `ADR-002_Lens_Selection.md` — Status: Proposed (depends on ADR-001)
- `ADR-003_Microcontroller.md` — Status: Proposed
- `ADR-004_Trigger_Mechanism.md` — Status: Proposed (depends on ADR-001, ADR-003)
- `ADR-005_Housing_Material.md` — Status: Proposed
- `ADR-006_Port_Design.md` — Status: Proposed (depends on ADR-001, 002, 005)
- `ADR-007_Battery_Architecture.md` — Status: Proposed (depends on ADR-003, 005)
- `ADR-008_Lighting_Strobe_Selection.md` — Status: Proposed (depends on ADR-001, 004, 007)

**How It Works:**
- Each ADR has: Context, Options Considered, Rationale, Consequences, Validation Plan
- Immutable records (old ADRs stay when superseded)
- ADR validation plans are the seeds for `09_Test_Plan.md`
- Portfolio evidence of engineering thinking

**⚠️ ALL ADRs ARE PROPOSED** — User must conduct trade studies before accepting any!

---

## 🔬 Key Concepts to Understand

### Architecture Decision Records (ADRs)
**Most important concept in the architecture document!**

Format for each decision:
- **Context:** What problem needs solving?
- **Options Considered:** List alternatives with pros/cons
- **Decision:** What was chosen (after trade study)
- **Rationale:** WHY this option over others
- **Consequences:** What this enables, what constraints it creates
- **Validation:** How to verify this was right choice

**ADRs are immutable** - if decision changes, write new ADR superseding old one.

### Interface Control Documents (ICDs)
Define connections between subsystems:
- Physical connectors
- Signal types (digital, analog, power)
- Voltage levels, timing, protocols
- Failure modes

**Purpose:** Prevent "it doesn't fit!" during integration

### Trade Studies (Pugh Matrices)
Objective decision-making framework:
1. List evaluation criteria (cost, performance, availability, etc.)
2. Weight criteria by importance (1-5)
3. Score each option against criteria
4. Calculate weighted scores
5. Select highest score, document in ADR

**Location:** Trade studies live in `hardware/electrical/engineering_workbook.xlsx` (to be created)

---

## 🎯 User's Next Steps (Priority Order)

### Immediate Actions
1. **Read templates** (don't fill in yet, just absorb structure)
2. **Start with `00_Context.md`** - define problem and success metrics
3. **Move to `01_Requirements.md`** - document use cases and requirements
4. **Create engineering workbook Excel file** - set up trade study templates

### Research Phase
For each major decision:
- Survey existing solutions
- Read academic papers
- Check forums and GitHub
- Document findings

### Trade Studies
- Create Pugh matrix for each decision
- Score alternatives objectively
- Document in Excel
- Write ADR with decision

### Architecture Decisions
- Fill in ADR decisions in `02_System_Architecture.md`
- Complete all ICDs
- Validate through prototyping critical subsystems

---

## 💬 How to Interact with User

### Good Interactions ✅
```
User: "Help me figure out what camera sync accuracy I need"
AI: "Great question! This is Q-001 in your requirements doc. Here's how to research this:
1. Search for 'photogrammetry stereo synchronization requirements'
2. Check Agisoft's documentation for recommended specs
3. Look at commercial stereo rigs - what do they specify?
4. Consider an experiment: capture test scenes with varying sync deltas

I can help you set up a trade study once you gather this data. Check the 
inline comments in 01_Requirements.md under REQ-SYNC-001 for more guidance."
```

### Bad Interactions ❌
```
User: "What cameras should I use?"
AI: "I recommend Sony RX0 II cameras because they have good low-light performance."
```
**Why bad:** Makes decision for user without trade study, doesn't teach process

**Better response:**
```
AI: "That's ADR-001 (Camera Selection) in your architecture doc. Before I can recommend 
cameras, you need to:
1. Define your requirements (resolution, sync capability, cost limit)
2. Research options (action cams, mirrorless, compact)
3. Create a trade study in engineering_workbook.xlsx
4. Score alternatives using Pugh matrix

Would you like help setting up the trade study framework? Or should we start by 
clarifying your requirements?"
```

---

## 🎓 Teaching Opportunities

### When User Asks About [Topic], Explain:

**Requirements:**
- Difference between functional (WHAT) vs non-functional (HOW WELL)
- How to write testable requirements ("SHALL" statements)
- Requirements traceability (req → architecture → test)

**Architecture:**
- System decomposition (breaking into subsystems)
- Interface design (how parts connect)
- Decision documentation (ADRs)
- Validation before detailed design

**Trade Studies:**
- Objective vs subjective criteria
- Weighting factors
- When to trust scores vs engineering judgment

**Electrical Engineering (User's Learning Area):**
- Power budgets and current calculations
- Voltage regulation concepts
- Signal integrity basics
- Safety (isolation, fusing, ESD)

**Firmware:**
- Real-time constraints
- Interrupt handling
- State machines
- Embedded debugging

---

## 🔄 Project State Indicators

### Phase 0 (Current): Requirements & Architecture
**User is:**
- Filling in documentation templates
- Conducting research
- Running trade studies
- Making component selections (documented in ADRs)

**AI should help with:**
- Understanding requirements engineering
- Setting up trade study frameworks
- Explaining technical concepts
- Reviewing filled-in documentation

### Phase 1 (Future): Detailed Design
**Triggers:** All ADRs completed, architecture approved  
**User will:**
- Create CAD models
- Design circuits
- Write firmware architecture
- Define software pipeline

**AI should help with:**
- CAD best practices
- Circuit design guidance
- Firmware architecture patterns
- Software design patterns

### Phase 2 (Future): Build & Test
**Triggers:** Design complete, parts ordered  
**User will:**
- Fabricate housing
- Assemble electronics
- Write firmware code
- Test subsystems

**AI should help with:**
- Troubleshooting
- Code review
- Test procedure guidance
- Debug strategies

---

## 📊 Success Metrics for AI Assistance

**Good AI Help:**
- User learns WHY, not just WHAT
- User makes their own decisions (with guidance)
- Documentation gets better
- User gains confidence in engineering process

**Bad AI Help:**
- AI makes decisions for user
- User copies without understanding
- Documentation skips justification
- User doesn't learn underlying principles

---

## 🚀 Quick Reference Commands

**When user comes back after a break:**
1. Read this document (AI_SYNC.md)
2. Check PROJECT_STATUS.md for current phase
3. Ask: "What have you worked on since last time?"
4. Review filled-in sections of templates
5. Help with next steps

**When user asks to continue documentation:**
- Check which templates already exist (currently: 00, 01, 02)
- Check which templates need creating (03-10)
- Confirm component decisions are made before creating detailed design docs
- Use same inline workbook style for new templates

**When user mentions component decisions:**
- Ask: "Have you done a trade study?"
- Check: "Is this documented in an ADR?"
- Verify: "Have you validated this choice through testing/research?"

---

## 📝 Document Update Log

| Date | What Changed | Why |
|:---|:---|:---|
| 2026-02-12 | Initial creation | Establish project state baseline |
| 2026-02-12 | Moved to /project-meta/ | Organize repository structure |
| 2026-02-12 | Added decision log info | Document ADR framework |
| 2026-02-22 | Major update | Docs 03–10 created; all 8 ADRs initialized; research folder confirmed as empty placeholders |

---

**Remember:** This is a **learning project**. The goal is not just to build a rig, but to master systems engineering methodology. Prioritize teaching over doing!
