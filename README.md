# Dive Photogrammetry Rig

**An open-source underwater dual-camera system for 3D mapping of dive sites in the Pacific Northwest.**

---

## 🎯 Project Overview

This repository contains the complete design, build instructions, and software pipeline for a waterproof stereoscopic camera rig optimized for shallow-water photogrammetry (0-30m depth). The system will synchronize two cameras to capture overlapping imagery suitable for structure-from-motion (SfM) reconstruction.

**Target Use Case:** Documenting Seattle-area dive sites (Cove 2, Hood Canal, etc.) with millimeter-scale 3D models for dive planning, marine biology research, and environmental monitoring.

**Current Status:** Phase 0 - Project Definition  
**⚠️ No hardware or software decisions have been finalized. This is an active learning and design project.**

---

## 📁 Repository Structure

```
/dive-photogrammetry-rig
├── /docs              → Project documentation (templates with inline learning)
│   ├── 00_Context.md              → Project vision & competitive analysis
│   ├── 01_Requirements.md         → Product requirements document (PRD)
│   ├── 02_System_Architecture.md  → System design & ADRs
│   └── /decision_log              → Architecture Decision Records
│
├── /hardware          → Mechanical & electrical design (when created)
│   ├── /mechanical                → CAD files, drawings
│   └── /electrical                → Schematics, BOM, trade studies
│
├── /firmware          → Embedded code for sync controller (when components selected)
├── /software          → PC-side image processing pipeline (when workflow defined)
├── /research          → Background research and references
├── /validation        → Test reports & results
├── /data              → LOCAL ONLY (gitignored) - Raw images & 3D models
│
├── /project-meta      → Project management & AI context
│   ├── PROJECT_STATUS.md          → Current project status
│   ├── AI_SYNC.md                 → Context for AI assistants
│   ├── TEMPLATE_GUIDE.md          → How to use documentation templates
│   ├── QUICKSTART.md              → Getting started guide
│   └── SESSION_SUMMARY.md         → Latest session notes
│
├── README.md          → This file
└── LICENSE            → MIT License
```

---

## 🎓 Project Approach

This project follows a **professional New Product Introduction (NPI) workflow** as a learning exercise:

1. **Requirements** → Define what system must do
2. **Trade Studies** → Objectively evaluate component options
3. **Architecture** → Design how subsystems connect
4. **Detailed Design** → CAD, schematics, firmware design
5. **Prototype** → Build and test
6. **Validation** → Design Verification Testing (DVT)
7. **Refinement** → Iterate based on results

**All major decisions require documented trade studies and Architecture Decision Records (ADRs).**

---

## 📚 Documentation Philosophy

This project uses **"Docs as Code"** methodology with **inline learning workbooks**.

All documentation templates include extensive HTML comments (`<!-- -->`) that:
- 📚 Explain engineering concepts and industry practices
- 💡 Provide practical tips and examples
- ⚠️ Warn about common mistakes
- Show good vs bad approaches

**Purpose:** Learn professional systems engineering practices while building the project.

---

## 🚀 Getting Started

### If You're New Here

1. **Read the context**: Start with [`project-meta/AI_SYNC.md`](project-meta/AI_SYNC.md) to understand where we are
2. **Check status**: Review [`project-meta/PROJECT_STATUS.md`](project-meta/PROJECT_STATUS.md) for current phase
3. **Quick start**: See [`project-meta/QUICKSTART.md`](project-meta/QUICKSTART.md) for next steps
4. **Template guide**: Read [`project-meta/TEMPLATE_GUIDE.md`](project-meta/TEMPLATE_GUIDE.md) to understand the documentation

### If You're Contributing or Following Along

1. Clone the repository
2. Read documentation templates in `/docs` folder (start with `00_Context.md`)
3. Note that inline comments are part of the learning experience - read them!
4. Component decisions will be documented in `/docs/decision_log/` as ADRs

---

## 📊 Current Phase: Phase 0 - Requirements & Architecture

### What's Available Now ✅
- Documentation templates with inline learning
- Repository structure
- Process framework (requirements → architecture → build)

### What's Being Worked On 🚧
- Defining project requirements
- Competitive analysis and research
- Component trade studies
- Architecture decisions (documented as ADRs)

### What's Not Started Yet ⏸️
- Component selection (cameras, microcontroller, housing materials)
- CAD modeling
- Circuit design  
- Firmware development
- Software pipeline implementation
- Physical build
- Testing

**No examples in documentation (Sony RX0, Arduino, GoPro, etc.) represent actual decisions - they are placeholders for illustration.**

---

## 🎯 Learning Objectives

This is a multi-disciplinary learning project covering:

- **Camera Architecture** (building on existing imaging/CV expertise)
- **Electrical Engineering** (primary learning area - power systems, circuits)
- **Firmware Development** (embedded systems, real-time constraints)
- **Mechanical Design** (waterproofing, CAD, fabrication)
- **Software Engineering** (data pipelines, automation)
- **Systems Integration** (bringing subsystems together)
- **Professional Documentation** (requirements, architecture, test plans)

---

## 🔧 Methodology Highlights

### Requirements Engineering
- User stories and use cases
- Functional requirements (SHALL statements)
- Non-functional requirements (performance, reliability, cost)
- Requirements traceability matrix

### Architecture Decision Records (ADRs)
Every major decision documented with:
- Context (what problem needs solving)
- Options considered (alternatives with pros/cons)
- Decision (what was chosen)
- Rationale (why this option)
- Consequences (trade-offs accepted)
- Validation (how to verify)

### Trade Studies
Objective decision-making using Pugh matrices:
- Define evaluation criteria
- Weight criteria by importance
- Score alternatives
- Document in `/hardware/electrical/engineering_workbook.xlsx`

---

## 🛠️ Technology Stack (To Be Determined)

Component selections will be made through trade studies and documented in Architecture Decision Records.

**Placeholder categories (decisions pending):**
- Cameras: [TBD - see ADR-001]
- Trigger mechanism: [TBD - see ADR-004]
- Microcontroller: [TBD - see ADR-003]
- Housing material: [TBD - see ADR-005]
- Processing software: [TBD]

---

## 📋 Project Principles

1. **Requirements before architecture** - Know what before deciding how
2. **Trade studies before decisions** - Objective evaluation, not guesses
3. **Documentation before implementation** - Think before building
4. **Validation through testing** - Prove it works
5. **Learning over speed** - Understand the why, not just the what

---

## 🤝 Contributing & Collaboration

This is primarily a solo learning project, but:

- **Open to feedback** on documentation and approach
- **Questions welcome** about methodology or technical choices
- **Interested in similar projects** - share your stereo rig designs!
- **Attribution appreciated** if you use this methodology

---

## 📧 Contact

**Project Lead:** Jared  
**Project Focus:** Systems engineering learning through practical application

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🔖 Quick Links

### Project Management
- **For AI Assistants:** [`project-meta/AI_SYNC.md`](project-meta/AI_SYNC.md) - Complete context document
- **Current Status:** [`project-meta/PROJECT_STATUS.md`](project-meta/PROJECT_STATUS.md)
- **Getting Started:** [`project-meta/QUICKSTART.md`](project-meta/QUICKSTART.md)
- **Template Guide:** [`project-meta/TEMPLATE_GUIDE.md`](project-meta/TEMPLATE_GUIDE.md)
- **Latest Session:** [`project-meta/SESSION_SUMMARY.md`](project-meta/SESSION_SUMMARY.md)

### Technical Documentation
- **Requirements:** [`docs/01_Requirements.md`](docs/01_Requirements.md)
- **Architecture:** [`docs/02_System_Architecture.md`](docs/02_System_Architecture.md)
- **Decision Log:** [`docs/decision_log/`](docs/decision_log/)

---

**Status as of 2026-02-12:** Documentation framework established. Entering requirements definition and trade study phase.
