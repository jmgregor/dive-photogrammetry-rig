# Strobe / Lighting Research

<!-- ============================================================
     RESEARCH GUIDE: strobe_research.md
     
     PURPOSE: This file is YOUR research journal for ADR-008
     (Lighting / Strobe Selection). It is intentionally empty —
     your job is to discover what matters and fill it in.
     
     WHY LIGHTING IS ITS OWN RESEARCH THREAD:
     Underwater lighting is not just "pick a strobe." It directly
     affects image quality (color, exposure consistency), sync
     architecture (ADR-004), power budget (ADR-007), and housing
     design (port count, cable penetrators). Research here touches
     nearly every other subsystem.
     
     RELATIONSHIP TO OTHER DOCUMENTS:
     - Your camera decision (ADR-001) constrains sync options
     - Your trigger decision (ADR-004) must accommodate strobe firing
     - Power requirements feed into ADR-007_Battery_Architecture.md
     - Physical form factor feeds into 05_Mechanical_Design.md
     - Final decision lives in ADR-008_Lighting_Strobe_Selection.md
     
     HOW TO USE THIS FILE:
     1. Work through each section in order
     2. Fill in your actual findings (not guesses or AI suggestions)
     3. Note your sources — you'll want them for the ADR
     4. Flag cross-dependencies as you find them
     5. When research is complete, draft ADR-008
     
     ⚠️  DO NOT pre-fill product recommendations or decisions.
         The value is in your own synthesis from real sources.
     ============================================================ -->

**Status:** 🔴 Not started  
**Feeds Into:** `docs/decision_log/ADR-008_Lighting_Strobe_Selection.md`  
**Depends On:** ADR-001 (Camera Selection) — sync method affects strobe interface  
**Also Affects:** ADR-004 (Trigger), ADR-007 (Battery), 05_Mechanical_Design.md

---

## Step 1 — Understand Why Lighting Matters for Photogrammetry

<!-- Before researching products, understand the problem you're solving.
     Underwater photogrammetry has specific lighting requirements that
     differ from underwater photography for aesthetics.
     
     Research questions to ground your thinking:
     
     (a) Color shift: Water absorbs red wavelengths rapidly with depth.
         At what depth does ambient light become unusable for color-accurate
         photogrammetry? What does the literature say about artificial lighting
         requirements at PNW dive site depths (10–40m)?
     
     (b) Consistency: Photogrammetry software reconstructs 3D geometry by
         matching features across images. Inconsistent exposure or color between
         frames (and between cameras) confuses feature matching.
         What does consistent lighting require from a strobe?
     
     (c) Backscatter: Strobe position relative to lens axis dramatically
         affects backscatter from particulates. How does this interact with
         stereo rig geometry? (You have two cameras — where do strobes mount?)
     
     (d) Sync: Unlike still photography where timing is loose, stereo
         photogrammetry requires both cameras to fire at the same instant.
         How does strobe firing interact with camera sync? -->

### Lighting Problem Summary

**Depth range for this project:** _[from your requirements]_ meters

**Ambient light usable at target depth?** Yes / No / Marginal — explain:

_[Fill in after research]_

**Key insight from literature on artificial lighting for UW photogrammetry:**

_[Fill in with sources]_

---

## Step 2 — Strobe vs Video Light: Understanding the Options

<!-- Two fundamentally different approaches. Research both before deciding.
     
     STROBES (flash):
     - High peak power, very short duration
     - Sync with shutter (must fire at correct moment)
     - Guide number determines exposure at distance
     - Recycle time limits burst shooting
     - Color temperature: typically 5500–6000K
     
     VIDEO LIGHTS (continuous):
     - Constant output, no sync complexity
     - Lower peak power, high heat/power draw
     - Easier for software (no timing concern)
     - May cause motion blur at slow shutter speeds
     - Lumen output and beam angle are key specs
     
     HYBRID APPROACHES:
     - Some systems use video lights for consistent exposure
       and skip strobes entirely
     - Some use strobes for primary exposure + video lights
       for modeling/focus assist
     
     Research question: What do underwater photogrammetry practitioners
     actually use? Check forums, GitHub repos, and papers. -->

### Option A: Strobes

**Sync interface options (research each):**

- Fiber optic (optical slave): _[how it works, latency, reliability]_
- Sync cord (electrical): _[how it works, depth rating concerns]_
- TTL pass-through: _[relevant for photogrammetry? why/why not]_
- Optical slave (ambient): _[works underwater? conditions?]_

**Advantages for photogrammetry:**

_[Fill in]_

**Disadvantages / complications:**

_[Fill in]_

---

### Option B: Video Lights (Continuous)

**Key specs to compare:**

- Lumen output at what beam angle?
- Color temperature consistency over battery life?
- Heat dissipation at depth (water cools, but housings may not)?
- Power draw vs your battery budget?

**Advantages for photogrammetry:**

_[Fill in]_

**Disadvantages / complications:**

_[Fill in]_

---

### Option C: Hybrid or No Artificial Lighting

<!-- Under what conditions could you shoot without strobes?
     Shallow dives + clear water + overcast sky?
     What are the depth and visibility limits? -->

_[Fill in after research]_

---

**Preliminary direction after understanding options:**

_[Don't decide yet — but note which direction your requirements are pointing]_

---

## Step 3 — Strobe Sync Deep Dive

<!-- If strobes remain viable after Step 2, you need to understand
     sync in detail. This section is critical because it directly
     affects ADR-004 (Trigger Mechanism).
     
     Core problem: Strobe must fire during the camera's open shutter.
     With two cameras, BOTH shutters must be open AND strobe must fire.
     
     Research questions:
     
     (a) Fiber optic sync: How does the camera's built-in flash output
         (or sync port) trigger a fiber optic strobe? What cameras support this?
         What is the sync latency of fiber optic vs sync cord?
     
     (b) What is "X-sync" and why does it matter?
         Research mechanical vs electronic shutter sync speed implications.
     
     (c) For STEREO specifically: If camera A fires the strobe via fiber optic,
         does camera B need its own strobe? Or does one strobe illuminate both?
         What are the geometric implications of strobe placement?
     
     (d) TTL vs Manual: Why do photogrammetry applications almost always
         use manual strobe power? (Hint: consistency is more important than
         automatic exposure optimization) -->

### Sync Method Research

**Fiber optic sync:**

- How it works: _[fill in]_
- Typical latency: _[fill in with sources]_
- Depth rating considerations: _[fiber optic cables, connectors]_
- Compatible camera requirement: _[fill in]_

**Sync cord (electrical):**

- How it works: _[fill in]_
- Connector standards (Nikonos, mini sync, etc.): _[fill in]_
- Depth rating considerations: _[fill in]_
- Risk of flooding vs fiber optic: _[fill in]_

**Stereo-specific sync question:**

_How do you ensure both cameras capture images illuminated by the same strobe burst?_

_[This is a key design question — research how others have solved it]_

---

## Step 4 — Pacific Northwest Dive Conditions

<!-- Your target environment constrains your lighting requirements.
     Research actual conditions at your target dive sites. -->

### Environmental Factors

**Typical visibility at PNW sites:**

_[research typical viz in feet/meters at sites you plan to dive]_

**Water clarity (particulate load):**

_[how does this affect backscatter risk?]_

**Depth range for target sites:**

_[from your requirements — confirm against actual site profiles]_

**Ambient light at depth (seasonal variation):**

_[PNW has strong seasonal light variation. Does this matter for your use case?]_

**Implication for lighting power requirement:**

_[what guide number / lumen output does this suggest you need?]_

---

## Step 5 — Strobe Candidate Research

<!-- Only fill this in after Steps 1–4 are complete.
     You'll have a much clearer sense of what specs actually matter.
     
     Categories to research:
     - Dedicated UW strobes (Ikelite, Sea&Sea, Inon, Kraken, etc.)
     - Video light brands (Big Blue, Kraken, Backscatter, etc.)
     - DIY strobe options (for budget or custom sync requirements)
     
     For each candidate, find out:
     - Sync interface (fiber / cord / optical slave)
     - Guide number OR lumen output
     - Recycle time (limits your shooting pace)
     - Battery capacity (shots per charge)
     - Depth rating
     - Physical dimensions (affects rig geometry)
     - Price
     - Community reputation (real-world failure modes?) -->

### Candidate: _[Strobe / Light Model]_

- **Type:** Strobe / Video light / Hybrid
- **Sync interface:** 
- **Output:** GN ___ / ___ lumens at ___ degrees
- **Recycle time:** 
- **Battery:** ___ shots per charge / ___ hours runtime
- **Depth rating:** 
- **Dimensions:** 
- **Price:** 
- **Community feedback:** 
- **Source links:**

---

### Candidate: _[Strobe / Light Model]_

<!-- Copy this block for each additional candidate -->

---

## Step 6 — Geometric Considerations

<!-- Strobe placement on a stereo rig is non-trivial.
     Think through these before committing to a strobe form factor.
     
     Questions to consider:
     
     (a) Single strobe centered between cameras vs two strobes (one per camera)?
         What are the backscatter implications of each?
     
     (b) How far from the lens axis should strobes be for your target distance?
         (Research the "45-degree rule" for strobe placement.)
     
     (c) Do the strobe arm lengths affect buoyancy / balance of the rig?
     
     (d) Will strobe arms appear in the field of view of either camera?
         (This depends on your baseline distance and field of view — 
          you may not know this yet until camera is selected.) -->

### Rig Geometry Notes

**Strobe configuration (thinking through options):**

_[Single vs dual, placement rationale]_

**Backscatter mitigation strategy:**

_[Fill in after research]_

**Unknown until camera selected:**

_[Note what you can't finalize yet and why]_

---

## Step 7 — Cross-Subsystem Dependencies

<!-- Document how your findings here affect other ADRs.
     This is important — it prevents surprises during integration. -->

| This Finding | Affects | How |
|:---|:---|:---|
| Strobe sync method chosen | ADR-004 Trigger | Trigger must provide compatible sync signal |
| Strobe power draw | ADR-007 Battery | Add watts to power budget |
| Strobe physical size | 05_Mechanical_Design | Arm attachment points, housing layout |
| Fiber optic requirement | ADR-001 Camera | Camera must have compatible sync output |
| _[Add rows as you discover dependencies]_ | | |

---

## Step 8 — Open Questions & Blockers

| Question | Why It Matters | How to Resolve |
|:---|:---|:---|
| | | |
| | | |

---

## Step 9 — Research Log

| Date | What I Researched | Key Findings | Sources |
|:---|:---|:---|:---|
| | | | |
| | | | |

---

## Step 10 — Ready for Trade Study?

- [ ] Strobe vs video light decision made (or rationale for hybrid) — Step 2
- [ ] Sync method researched and compatible with camera direction — Step 3
- [ ] PNW conditions quantified (viz, depth, ambient light) — Step 4
- [ ] 3–5 viable candidates identified with real specs — Step 5
- [ ] Geometric placement thought through — Step 6
- [ ] Cross-subsystem dependencies documented — Step 7
- [ ] Open questions documented — Step 8

**When all boxes are checked:** Add strobe row to Pugh matrix in `hardware/electrical/engineering_workbook.xlsx`, then draft `ADR-008_Lighting_Strobe_Selection.md`.

---

*Messy research notes are fine here. Synthesized conclusions go in the ADR.*
