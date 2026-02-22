# Project Context: Underwater Photogrammetry Rig

<!-- 
📚 LEARNING NOTES:
This document serves as your "Executive Summary" or "One-Pager" - the document you'd 
show to a senior engineer or potential collaborator to quickly understand your project.

In industry, this is often called:
- Product Brief (for PMs)
- Technical Brief (for engineers)
- Competitive Analysis (for market research)

Keep it to 2-3 pages max. The goal: someone should understand your project's value 
proposition in 5 minutes of reading.
-->

---

## 1. Executive Summary

<!-- 
💡 TIP: Write this section LAST, after you've completed the rest of the document.
The executive summary distills everything below into 3-4 sentences.

Good formula: Problem → Solution → Differentiation → Success Metric
-->

**Project Name:** [Your project name - make it memorable]

**One-Liner:** [Single sentence describing what this is and why it matters]
<!-- Example: "An open-source underwater stereoscopic camera rig that achieves sub-millisecond 
synchronization for high-fidelity 3D reconstruction at 1/10th the cost of commercial systems." -->

**Target User:** [Who is this for? Be specific.]
<!-- Example: "Technical divers and marine researchers who need affordable 3D mapping tools 
for documentation and scientific study in Pacific Northwest waters." -->

---

## 2. Problem Statement

<!-- 
📚 LEARNING: A strong problem statement follows this structure:
1. Current situation (status quo)
2. Pain points (what's broken/missing)
3. Impact (why does this matter)
4. Gap (what existing solutions miss)

Avoid jumping to solutions here - just describe the problem space.
-->

### 2.1 Current State
[Describe how underwater 3D mapping is done today]

<!-- Example points to cover:
- Existing photogrammetry workflows
- Available hardware options
- Typical costs and complexity
- Who can/cannot access this technology
-->

### 2.2 Pain Points
[What problems exist with current approaches?]

<!--
Consider these dimensions:
- Technical limitations (sync accuracy, image quality, depth rating)
- Economic barriers (cost, complexity)
- Operational challenges (setup time, reliability, data management)
- Accessibility (expertise required, availability)
-->

### 2.3 Why This Matters
[What's the impact of solving this problem?]

<!--
Think about:
- Your personal goals (dive site documentation, learning)
- Broader applications (marine research, wreck mapping, conservation)
- Skill development (what you'll learn)
- Portfolio value (demonstrating engineering capability)
-->

---

## 3. Proposed Solution

<!-- 
📚 LEARNING: This is your "value proposition" - how your solution addresses the pain points.

Industry tip: Focus on WHAT you're building and WHY it's different.
Don't get into HOW yet (that's for the Architecture doc).

Good structure:
- High-level approach
- Key differentiators (what makes this unique)
- Core principles (what you won't compromise on)
-->

### 3.1 Solution Overview
[2-3 sentences describing your approach]

### 3.2 Key Differentiators
[What makes your solution unique compared to alternatives?]

<!-- Example structure:
**1. Technical Differentiation:**
   - [Specific technical advantage, e.g., "Hardware-based sync vs software sync"]
   
**2. Economic Differentiation:**
   - [Cost advantage, e.g., "Open-source design, <$1500 total cost"]
   
**3. Operational Differentiation:**
   - [Usability advantage, e.g., "Designed for solo diver operation"]
-->

### 3.3 Core Design Principles
[What are your non-negotiables?]

<!--
Examples:
- "Reliability over features" - System must work consistently, even if limited capability
- "Open-source first" - All designs and code publicly available
- "Solo-operable" - No support crew required
- "Maintainable" - Serviceable with common tools

These principles guide future trade-off decisions.
-->

---

## 4. Success Metrics (KPIs)

<!-- 
📚 LEARNING: KPIs (Key Performance Indicators) make success measurable and objective.

Industry practice: Define three tiers
1. Target (ideal case - what you're shooting for)
2. Threshold (minimum acceptable - below this = failure)
3. Stretch (aspirational - nice to achieve but not required)

Make metrics SMART: Specific, Measurable, Achievable, Relevant, Time-bound
-->

| Metric Category | Metric | Target | Threshold | How Measured |
|:---|:---|:---|:---|:---|
| **Synchronization** | Camera trigger accuracy | [e.g., <1ms] | [e.g., <5ms] | [Bench test with stopwatch photography] |
| **Imaging** | 3D reconstruction accuracy | [e.g., <2cm @ 2m] | [e.g., <5cm @ 2m] | [Known-dimension calibration object] |
| **Mechanical** | Depth rating | [e.g., 40m] | [e.g., 30m] | [Pressure chamber test] |
| **Operational** | Buoyancy | [e.g., Neutral ±50g] | [e.g., <200g negative] | [Underwater scale] |
| **Economic** | Total BOM cost | [e.g., <$1200] | [e.g., <$1500] | [Excel BOM tracker] |
| **Usability** | Pre-dive setup time | [e.g., <10 min] | [e.g., <15 min] | [Timed procedure following SOP] |
| **Reliability** | Dive cycles before service | [e.g., 50 dives] | [e.g., 20 dives] | [Field testing log] |

<!-- 
💡 TIP: Leave cells blank initially marked as [TBD]. You'll refine these as you 
develop requirements and conduct trade studies.

Example workflow:
1. Start with rough estimates based on research
2. Refine after component selection (e.g., camera specs inform resolution targets)
3. Finalize after prototype testing
-->

---

## 5. Competitive / Landscape Analysis

<!--
📚 LEARNING: Competitive analysis helps you:
1. Learn from existing solutions (what works, what doesn't)
2. Identify gaps in the market (your opportunity)
3. Set realistic expectations (what's achievable)
4. Justify your approach (why build vs buy)

Industry tip: Use a comparison matrix to be objective.
-->

### 5.1 Existing Solutions

| Solution | Type | Cost | Pros | Cons | Why Not This? |
|:---|:---|:---|:---|:---|:---|
| [Example: Commercial System X] | Professional | $15K+ | [Proven, supported] | [Expensive, complex] | [Budget constraint] |
| [Example: DIY GoPro Rig] | Consumer | $800 | [Cheap, documented] | [No hardware sync] | [Technical limitation] |
| [Example: Custom Solution Y] | Academic | N/A | [Published data] | [Not available] | [Need to build own] |

<!--
Add 3-5 alternatives. For each, research:
- Technical specifications
- Cost (if available)
- User reviews or published results
- Why it doesn't meet YOUR needs

Sources to check:
- Research papers (Google Scholar: "underwater photogrammetry")
- Commercial products (SeaGIS, 3D at Depth)
- DIY forums (r/photogrammetry, DIYROV.com)
- GitHub (search: underwater stereo camera)
-->

### 5.2 Market Gap / Opportunity
[What niche does your solution fill that others don't?]

<!--
Example template:
"Existing commercial systems ($$$$) are too expensive for hobbyist/researcher use.
DIY solutions using action cameras lack synchronization accuracy for high-quality reconstruction.
**Gap:** Need for affordable (<$2K), technically rigorous system with proper sync and documentation."
-->

---

## 6. Project Scope

<!--
📚 LEARNING: Scope definition prevents "scope creep" - the tendency for projects 
to expand beyond original intent.

Use "In Scope" vs "Out of Scope" to set clear boundaries.
This helps you say "no" to feature requests (even your own!) later.
-->

### 6.1 In Scope (Version 1.0)
- [Core features that MUST be included]

<!--
Examples:
- Synchronized stereo image capture
- Waterproof housing to 30m
- Manual trigger operation
- Python-based processing pipeline
- Dive site 3D model output
-->

### 6.2 Out of Scope (Future Versions)
- [Features you're explicitly NOT building now]

<!--
Examples:
- Video capture (stills only for V1)
- Real-time 3D preview
- Automated object recognition
- Depths >40m
- Multi-rig synchronization
- Cloud processing integration

💡 TIP: This list is valuable! These become your "V2 roadmap" after V1 succeeds.
-->

### 6.3 Assumptions & Dependencies
[What needs to be true for this project to succeed?]

<!--
Examples:
**Assumptions:**
- User has access to PC for processing (Metashape or equivalent)
- User has basic diving certification and gear
- Dive sites have visibility >2m

**Dependencies:**
- Component availability (cameras, sensors, O-rings)
- Access to fabrication tools (3D printer or machine shop)
- Software licenses (if using commercial photogrammetry software)
-->

---

## 7. Constraints

<!--
📚 LEARNING: Constraints are hard limits you cannot change.
In industry, these often come from:
- Regulations (safety standards, certifications)
- Budget (hard funding limits)
- Physics (fundamental limitations)
- Timeline (fixed deadlines)

For a solo project, YOU define most constraints, but document them so you 
don't accidentally violate them later.
-->

### 7.1 Hard Constraints (Cannot Change)
- **Budget:** [e.g., Total project cost <$2500 including cameras]
- **Timeline:** [e.g., First dive test by [DATE] for dive season]
- **Physical:** [e.g., Must fit in checked luggage for travel]
- **Skills:** [e.g., No custom PCB fabrication - use dev boards]

### 7.2 Soft Constraints (Flexible)
- [Things you prefer to avoid but could work around]

<!--
Examples:
- Prefer off-the-shelf components over custom fabrication
- Prefer open-source software over commercial licenses
- Prefer modular design for easier troubleshooting
-->

---

## 8. Risk Assessment

<!--
📚 LEARNING: Risk management is core to engineering projects.
Format: Risk → Impact → Probability → Mitigation

Industry uses risk matrices: Probability (Low/Med/High) × Impact (Low/Med/High) = Risk Level
-->

| Risk | Impact | Probability | Mitigation Strategy |
|:---|:---|:---|:---|
| [e.g., Housing leak destroys cameras] | High | Medium | [Pressure test to 1.5x depth, vacuum check, insurance] |
| [e.g., Sync timing insufficient for photogrammetry] | High | Low | [Early prototype testing, validate requirements before build] |
| [e.g., Budget overrun] | Medium | Medium | [Track costs in Excel, identify must-haves vs nice-to-haves] |

<!--
💡 TIP: Add 5-7 major risks. This becomes your "worry list" - what keeps you up at night.
Update this as you learn more during the project.
-->

---

## 9. Next Steps / Roadmap

<!--
📚 LEARNING: This section provides a high-level timeline.
Don't get too detailed here - that's for project management tools.

Use phases to break work into manageable chunks.
-->

### Phase 0: Requirements & Planning (Current)
- [ ] Finalize requirements document
- [ ] Complete competitive analysis
- [ ] Conduct component trade studies
- [ ] Establish success metrics

**Exit Criteria:** Requirements approved, trade studies documented, architecture ready to design

### Phase 1: Detailed Design
- [ ] System architecture document
- [ ] CAD modeling (housing)
- [ ] Electrical schematics
- [ ] Firmware architecture

**Exit Criteria:** Design review passed, BOM finalized, ready for prototype

### Phase 2: Prototype Build
- [ ] Fabricate housing
- [ ] Assemble electronics
- [ ] Develop firmware
- [ ] Write processing software

**Exit Criteria:** Prototype assembled, bench tests passed

### Phase 3: Testing & Validation
- [ ] DVT (Design Verification Testing)
- [ ] Field testing (pool, then ocean)
- [ ] Iterate based on results

**Exit Criteria:** All tests passed, system reliable

### Phase 4: Deployment & Documentation
- [ ] First production dive
- [ ] Process and publish results
- [ ] Final documentation
- [ ] Open-source release

**Exit Criteria:** Published project, demonstrated capability

---

## 10. Learning Objectives

<!--
🎯 UNIQUE TO YOUR PROJECT: Since this is a learning exercise, document what 
skills you want to develop. This helps you prioritize where to invest time 
vs where to use off-the-shelf solutions.
-->

### Technical Skills to Develop
- [ ] Camera architecture and imaging pipeline design
- [ ] Electrical engineering (circuit design, power systems)
- [ ] Firmware development (embedded systems, synchronization)
- [ ] Mechanical design (waterproof housings, precision tolerances)
- [ ] Software engineering (data pipelines, automation)
- [ ] Systems integration (bringing subsystems together)

### Professional Skills to Demonstrate
- [ ] Requirements engineering (writing a PRD)
- [ ] Architecture documentation (creating a SAD)
- [ ] Trade study methodology (decision matrices)
- [ ] Test planning and execution (DVT)
- [ ] Project documentation (artifact creation)
- [ ] Cross-functional thinking (wearing multiple "hats")

<!--
💡 TIP: Reference this section when making trade-off decisions.
Example: "Should I buy a commercial housing or design custom?"
→ Check learning objectives: Do I want to learn mechanical design? 
   If yes: design custom. If no: buy commercial and focus elsewhere.
-->

---

**Document Status:** [Draft / In Review / Approved]  
**Last Updated:** [Date]  
**Next Review:** [When to revisit this - e.g., after Phase 0 complete]

<!--
📚 FINAL LEARNING NOTE:
This document is a living artifact. You'll update it as you learn more.

Typical update triggers:
- After completing trade studies (refine competitive analysis)
- After prototype testing (update risk assessment)
- When scope changes (update in/out of scope)
- At phase transitions (update next steps)

In industry, this document often gets presented to stakeholders for project approval.
For your solo project, it's YOUR alignment tool - come back here when you're unsure 
about direction.
-->