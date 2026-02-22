# Quick Start Guide for Dive Photogrammetry Rig

**⚠️ IMPORTANT: This project is in Phase 0 - Requirements Definition**

No hardware or software decisions have been made yet. This guide helps you navigate the current state and next steps.

---

## Current Project State

### ✅ What's Ready
- Repository structure established
- Documentation framework created
- Requirements template in progress
- Git configuration complete

### ⬜ What's Not Decided Yet
- Camera selection (no specific models chosen)
- Trigger mechanism (IR/wired/wireless)
- Housing design approach
- Microcontroller choice
- Power architecture
- Processing software

### 🎯 Current Focus
**Defining requirements before making design decisions**

---

## How to Navigate This Project

### 1. Start with Context (5 minutes)
```bash
code docs/00_Context.md  # Read the "why" and competitive landscape
```

This explains the problem you're solving and what alternatives exist.

### 2. Review Requirements (15 minutes)
```bash
code docs/01_Requirements.md  # Understand what the system must do
```

This defines WHAT the system must accomplish (independent of HOW it will be built).

### 3. Understand the Process (10 minutes)  
```bash
code PROJECT_STATUS.md  # See where we are and what's next
```

---

## Your Next Actions (In Priority Order)

### Immediate (Next Session)

**1. Finalize Requirements (2-3 hours)**
- Review `docs/01_Requirements.md`
- Add any missing user stories
- Make requirements measurable and testable
- Mark document as "Requirements Approved"

**2. Set Up Engineering Workbook (1 hour)**
Create `hardware/electrical/engineering_workbook.xlsx` with these sheets:
- **Trade Studies** - Template for Pugh matrices
- **BOM** - Component list (empty for now)
- **Power Budget** - Power consumption calculations
- **Cost Tracker** - Running total vs $1,500 budget

### Near-Term (Next Week)

**3. Research Phase (4-6 hours)**
For each major component category, research options:

**Cameras:**
- Consumer mirrorless (Sony, Canon, Panasonic)
- Action cameras (GoPro, Insta360, DJI)
- Purpose-built underwater cameras
- Record: sensor size, resolution, low-light capability, cost, lens options

**Synchronization Methods:**
- IR trigger protocols (Sony, Canon)
- Wired trigger (GPIO, flash sync)
- Wireless (Bluetooth, WiFi)
- Record: timing accuracy, reliability, complexity, range

**Housing Options:**
- Commercial housings to modify
- DIY polycarbonate/acrylic
- 3D printed ABS/PETG
- Aluminum CNC
- Record: depth rating, cost, fabrication complexity, customization

**Processing Software:**
- Agisoft Metashape (commercial)
- Reality Capture (commercial)
- Meshroom (open source)
- Record: cost, automation level, output quality, OS support

**4. Conduct Trade Studies (2-4 hours per category)**
For each component decision:
1. List evaluation criteria (cost, performance, availability, etc.)
2. Weight criteria by importance (1-5 scale)
3. Score each option against criteria
4. Calculate weighted scores (Pugh matrix)
5. Document decision rationale

**5. Make Component Selections**
Based on trade study results:
- Select cameras with documented justification
- Choose trigger mechanism
- Decide on housing approach
- Select microcontroller (if needed)
- Define power strategy

### Future (After Trade Studies Complete)

**6. Write Architecture Document**
Once components are selected:
- Create system block diagram
- Document component selections
- Define interfaces
- Write theory of operation

**7. Begin Detailed Design**
- CAD modeling
- Electrical schematics  
- Firmware architecture
- Processing pipeline design

---

## Critical Rules

### Don't Jump Ahead
❌ Don't start CAD design until architecture is defined  
❌ Don't buy components until trade studies are complete  
❌ Don't write firmware until hardware is selected  
❌ Don't assume decisions are made

### Do This Instead
✅ Define requirements first  
✅ Document every decision with rationale  
✅ Use trade studies to compare options objectively  
✅ Validate assumptions through research and analysis

---

## Working with AI Assistants

You mentioned using both Claude and Gemini. Here's how to keep them aligned:

### Context Document for New Chats
Use the context dump you created - it clearly states:
- No decisions have been made yet
- Examples (Sony RX0, GoPro, etc.) are hypothetical
- Project is in Phase 0
- Focus on requirements before architecture

### Preventing Premature Assumptions
When asking for help:
- ✅ "Help me define requirements for camera sync accuracy"
- ✅ "What factors should I consider in a camera trade study?"
- ❌ "Design a trigger circuit for Sony cameras" (assumes Sony)
- ❌ "Write Arduino code for sync" (assumes Arduino)

### Claude Project Setup
For your Claude Project:
- Add `PROJECT_STATUS.md` to project knowledge
- Add `docs/01_Requirements.md` 
- This ensures Claude knows the current state

---

## Trade Study Example

**Camera Selection Trade Study Template:**

| Criteria | Weight | Option A: Sony A6400 | Option B: GoPro Hero12 | Option C: Canon R50 |
|----------|--------|---------------------|----------------------|-------------------|
| Low-light performance | 5 | Score: 4 (20pts) | Score: 2 (10pts) | Score: 5 (25pts) |
| Resolution | 4 | Score: 5 (20pts) | Score: 4 (16pts) | Score: 5 (20pts) |
| Cost | 3 | Score: 3 (9pts) | Score: 5 (15pts) | Score: 3 (9pts) |
| Lens flexibility | 3 | Score: 5 (15pts) | Score: 1 (3pts) | Score: 5 (15pts) |
| Size/weight | 2 | Score: 3 (6pts) | Score: 5 (10pts) | Score: 3 (6pts) |
| **TOTAL** | | **70 points** | **54 points** | **75 points** |

**Decision:** Canon R50 scores highest, but requires housing research. Document why in Excel.

---

## Key Questions to Answer

Before you can start building, answer these through research and trade studies:

### Technical Questions
- What sync accuracy is needed for photogrammetry? (literature review)
- What sensor size works best in low-light underwater? (camera reviews, tests)
- Can 3D printed housings reliably seal to 30m? (research, forums)

### Operational Questions
- How much gear can you comfortably carry on a dive? (practical constraint)
- What's your realistic budget? (hard constraint)
- What failure modes are acceptable? (risk tolerance)

### Process Questions
- What level of automation do you need? (time vs control trade-off)
- Cloud or local processing? (cost, privacy, upload time)
- Open source or commercial? (cost vs support)

---

## Resources for Research Phase

### Photogrammetry
- Agisoft tutorials and whitepapers
- r/photogrammetry community
- Academic papers on underwater photogrammetry

### Underwater Housing
- DIY housing build logs (YouTube, forums)
- Commercial housing teardowns
- O-ring design guides (Parker O-ring Handbook)

### Camera Synchronization
- Sony/Canon IR protocol documentation
- Multi-camera sync academic papers
- Existing stereo rig designs

### Component Suppliers
- McMaster-Carr (mechanical components, O-rings)
- DigiKey/Mouser (electronics)
- Amazon/B&H (cameras and accessories)

---

## Success Metrics

**Phase 0 Complete When:**
- [ ] Requirements document finalized and approved
- [ ] All major trade studies completed with documented results
- [ ] Component selections made with clear rationale
- [ ] Engineering workbook populated with initial data
- [ ] Architecture document ready to write

**Don't move forward until these are checked off!**

---

Remember: The goal of this project is not just to build a photogrammetry rig, but to **learn professional systems engineering methodology**. Take the time to do requirements and trade studies properly - it will save time and money later.

Good luck! 🤿
