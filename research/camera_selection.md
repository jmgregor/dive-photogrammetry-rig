# Camera Selection Research

<!-- ============================================================
     RESEARCH GUIDE: camera_selection.md
     
     PURPOSE: This file is YOUR research journal for ADR-001
     (Camera Selection). It is intentionally empty — your job
     is to discover what matters and fill it in.
     
     RELATIONSHIP TO OTHER DOCUMENTS:
     - Requirements come from 01_Requirements.md
     - Your findings here feed into ADR-001_Camera_Selection.md
     - Final decision lives in the ADR, not here
     - ADR acceptance unblocks 03_Camera_Architecture.md
     
     HOW TO USE THIS FILE:
     1. Work through each section in order
     2. Fill in your actual findings (not guesses)
     3. Note your sources — you'll want them for the ADR
     4. When a section reveals a new question, capture it
     5. When research is complete, draft ADR-001
     
     ⚠️  DO NOT pre-fill decisions or copy product recommendations
         from AI assistants. The value is in your own synthesis.
     ============================================================ -->

**Status:** 🔴 Not started  
**Feeds Into:** `docs/decision_log/ADR-001_Camera_Selection.md`  
**Blocked By:** Nothing — start here  
**Blocks:** ADR-001 acceptance → `docs/03_Camera_Architecture.md`

---

## Step 1 — Extract Requirements from PRD

<!-- Before researching cameras, write down what you actually need.
     Pull these from 01_Requirements.md. This prevents you from
     getting seduced by specs that sound impressive but don't matter.
     
     For each requirement, note the source (REQ-ID) so you can trace
     your camera decision back to a documented need.
     
     Common requirements to look for in your PRD:
     - Image resolution (what output resolution do you need from the 3D model?)
     - Sensor size (affects field of view, low-light, lens options)
     - Frame rate / shutter speed capability
     - Sync method requirements (hardware trigger vs software)
     - Housing compatibility (existing housing ecosystem?)
     - Budget per unit (you need two identical cameras)
     - Physical size / weight constraints
     - Battery life at depth
     - File format support (RAW vs JPEG for photogrammetry) -->

| Requirement | Value / Constraint | Source (REQ-ID) |
|:---|:---|:---|
| | | |
| | | |
| | | |

**Open questions this raises:**

<!-- Write any requirements that are currently [TBD] and need
     research to fill in. These become your research agenda. -->

- [ ] 
- [ ]

---

## Step 2 — Understand the Camera Ecosystem

<!-- Before evaluating specific cameras, understand the landscape.
     
     The main categories for underwater photogrammetry are:
     - Action cameras (GoPro-style): small, cheap housings, limited control
     - Compact cameras: more control, larger sensor options, varied housing support
     - Mirrorless / ILC: most control, largest sensors, expensive housings
     - Machine vision sensors: maximum control, raw sensor, requires custom integration
     
     Research question: What do existing open-source and commercial
     underwater stereo rigs actually use? Search:
     - GitHub: "underwater stereo photogrammetry"
     - OpenSfM, COLMAP community discussions
     - Research papers (Google Scholar: "underwater stereo rig")
     - Reef2Reef, ScubaBoard technical forums
     
     Document what you find below — not to copy their choices,
     but to understand the reasoning behind them. -->

### What Others Are Using

| Project / Product | Camera Used | Why (if documented) | Source |
|:---|:---|:---|:---|
| | | | |
| | | | |
| | | | |

**Patterns I notice:**

<!-- What trends do you see? Does everyone use the same category?
     What constraints seem to drive those choices? -->

_[Fill in after research]_

---

## Step 3 — Candidate Camera Categories

<!-- Now evaluate the categories against YOUR requirements.
     Don't evaluate specific cameras yet — evaluate the class.
     This lets you rule out entire categories before drowning
     in spec comparisons.
     
     For each category, research:
     - What sync mechanisms are available? (critical for stereo)
     - What housing options exist for PNW depths (130ft / 40m)?
     - What is the realistic per-unit cost including housing?
     - What are the known failure modes underwater?
     
     Rate each category PASS / MARGINAL / FAIL against your requirements.
     A FAIL in any must-have requirement eliminates the category. -->

### Category Assessment

**Action Cameras (e.g., GoPro-class)**

- Sync mechanism: _[research this]_
- Housing depth rating: _[research this]_
- Per-unit cost (camera + housing): _[research this]_
- Photogrammetry community adoption: _[research this]_
- Deal-breakers for your use case: _[fill in]_
- **Verdict:** PASS / MARGINAL / FAIL

<!-- Note: Pay special attention to sync. Frame sync on action cameras
     is often WiFi-based or relies on audio. What's the latency?
     What does the literature say about acceptable sync error for stereo? -->

---

**Compact Cameras (fixed or interchangeable lens)**

- Sync mechanism: _[research this]_
- Housing depth rating: _[research this]_
- Per-unit cost (camera + housing): _[research this]_
- Photogrammetry community adoption: _[research this]_
- Deal-breakers for your use case: _[fill in]_
- **Verdict:** PASS / MARGINAL / FAIL

<!-- Compact cameras often have multi-terminal or USB-C ports that
     support wired triggering. Does that matter for your sync approach? -->

---

**Mirrorless / ILC**

- Sync mechanism: _[research this]_
- Housing depth rating: _[research this]_
- Per-unit cost (camera + housing): _[research this]_
- Photogrammetry community adoption: _[research this]_
- Deal-breakers for your use case: _[fill in]_
- **Verdict:** PASS / MARGINAL / FAIL

---

**Machine Vision Sensors (raw sensor + custom board)**

- Sync mechanism: _[research this]_
- Housing depth rating: _[research this]_
- Per-unit cost (camera + housing): _[research this]_
- Photogrammetry community adoption: _[research this]_
- Deal-breakers for your use case: _[fill in]_
- **Verdict:** PASS / MARGINAL / FAIL

<!-- Machine vision sensors (e.g., Sony IMX series on Arducam or similar)
     offer hardware sync via GPIO but require you to write the full capture
     pipeline. Factor in firmware complexity — that's a large scope addition. -->

---

**Categories eliminated and why:**

_[After completing above, summarize what you ruled out and the deciding factor]_

---

## Step 4 — Photogrammetry-Specific Requirements

<!-- This section is about understanding what photogrammetry software
     actually needs from a camera — independent of your hardware preferences.
     
     Research questions to answer:
     
     (a) Sync accuracy: How close in time must both shutters fire?
         - Search "stereo photogrammetry synchronization error"
         - What does Agisoft Metashape documentation say?
         - What do research papers on underwater stereo report?
     
     (b) Calibration: What makes a camera easy to calibrate?
         - Fixed focal length preferred? Why?
         - Rolling vs global shutter — does it matter for slow-moving subjects?
         - What calibration target do you plan to use? (CharuCo, checkerboard?)
     
     (c) Overlap: What percentage of frame overlap is needed?
         - This affects your baseline and field of view requirements
     
     (d) Image quality vs file size: Does RAW matter for photogrammetry?
         - Research what practitioners actually use
         - Consider storage implications at depth (no card swaps) -->

### Sync Accuracy Requirement

**Research findings:**

_[Fill in with sources]_

**My requirement (derived from research):** _________ ms / μs

<!-- This feeds directly into REQ-SYNC-001 in your PRD and into
     the trigger mechanism decision (ADR-004). -->

---

### Shutter Type (Global vs Rolling)

**What the literature says:**

_[Fill in with sources]_

**My requirement:** Global / Rolling / Either (circle one and explain why)

---

### Image Format for Photogrammetry

**What practitioners use:**

_[Fill in with sources]_

**My decision:** RAW / JPEG / Both (explain tradeoff)

---

## Step 5 — Candidate Camera Shortlist

<!-- Only reach this step after completing Steps 1–4.
     Arriving here with requirements in hand prevents spec-sheet seduction.
     
     For each candidate:
     - Confirm it passes all MUST requirements from Step 1
     - Find real-world underwater photogrammetry use if possible
     - Note the housing options and their depth ratings
     - Check for known issues (lens distortion, sync limitations, EOL risk)
     
     Aim for 3–5 candidates max. More candidates = harder trade study.
     You'll score these in the engineering_workbook.xlsx Pugh matrix. -->

### Candidate: _[Camera Model]_

- **Category:** 
- **Sensor size / resolution:** 
- **Sync method available:** 
- **Housing options (with depth rating):** 
- **Estimated per-unit cost (camera + housing):** 
- **Known issues / community feedback:** 
- **Photogrammetry use cases found:** 
- **Source links:**

---

### Candidate: _[Camera Model]_

- **Category:** 
- **Sensor size / resolution:** 
- **Sync method available:** 
- **Housing options (with depth rating):** 
- **Estimated per-unit cost (camera + housing):** 
- **Known issues / community feedback:** 
- **Photogrammetry use cases found:** 
- **Source links:**

---

### Candidate: _[Camera Model]_

<!-- Copy this block for each additional candidate -->

---

## Step 6 — Open Questions & Blockers

<!-- Research rarely answers everything cleanly. Capture what
     remains uncertain so you can make a decision despite uncertainty,
     and flag it properly in the ADR. -->

| Question | Why It Matters | How to Resolve |
|:---|:---|:---|
| | | |
| | | |

---

## Step 7 — Research Log

<!-- Date-stamp your research sessions. Useful for knowing which
     findings are recent vs potentially stale (specs change, products EOL). -->

| Date | What I Researched | Key Findings | Sources |
|:---|:---|:---|:---|
| | | | |
| | | | |

---

## Step 8 — Ready for Trade Study?

<!-- Before moving to the Pugh matrix in engineering_workbook.xlsx,
     confirm you can check all of these: -->

- [ ] Requirements extracted from PRD (Step 1 complete)
- [ ] Camera categories evaluated (Step 3 complete)
- [ ] Photogrammetry-specific requirements defined (Step 4 complete)
- [ ] 3–5 viable candidates identified (Step 5 complete)
- [ ] Each candidate has a real housing option at required depth
- [ ] Sync mechanism is confirmed (not assumed) for each candidate
- [ ] Open questions documented (Step 6 complete)

**When all boxes are checked:** Build the Pugh matrix in `hardware/electrical/engineering_workbook.xlsx`, then draft `ADR-001_Camera_Selection.md`.

---

*This file is a research journal — messy notes are fine. The ADR is where conclusions live.*
