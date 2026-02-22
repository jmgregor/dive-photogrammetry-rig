# /research — Research Journal

<!-- ============================================================
     WHAT THIS FOLDER IS:
     
     This is your research scratchpad. Files here are living
     documents — messy, evolving, source-heavy. They are NOT
     polished deliverables.
     
     THE WORKFLOW:
     
         research/*.md        ←  raw findings (this folder)
               ↓
         engineering_workbook.xlsx  ←  Pugh matrix trade studies
               ↓
         docs/decision_log/ADR-*.md  ←  decisions + rationale
               ↓
         docs/03–07_*.md       ←  architecture documents
     
     Research informs trade studies. Trade studies justify decisions.
     Decisions live in ADRs. ADRs feed architecture documents.
     
     Nothing in this folder is a decision. Decisions live in ADRs.
     ============================================================ -->

## Research Files

| File | ADR It Feeds | Status |
|:---|:---|:---|
| `camera_selection.md` | ADR-001 Camera Selection | 🔴 Not started |
| `strobe_research.md` | ADR-008 Lighting / Strobe | 🔴 Not started |

<!-- Add rows as you create new research files.
     Status key: 🔴 Not started · 🟡 In progress · 🟢 Complete (ADR drafted) -->

---

## Research Order

<!-- Some decisions depend on others. Suggested sequence:
     
     1. Start with camera_selection.md
        Why: Camera choice constrains sync method, housing, lens options,
        and strobe interface. Nearly everything else follows from this.
     
     2. Then strobe_research.md
        Why: Strobe sync method depends on knowing your camera's
        sync output. Don't research strobes in a vacuum.
     
     3. Additional research files (create as needed):
        - lens_research.md → ADR-002
        - microcontroller_research.md → ADR-003
        - trigger_research.md → ADR-004 (depends on camera + strobe)
        - housing_research.md → ADR-005
        - port_research.md → ADR-006
        - power_research.md → ADR-007
     
     You don't need a separate research file for every ADR —
     some decisions are simple enough to research directly in the ADR.
     Use this folder for topics complex enough to warrant a structured
     research journal. -->

---

## How to Research Well

<!-- A few principles that help prevent common mistakes: -->

**Primary sources over secondary sources.**  
Manufacturer datasheets, academic papers, and forum posts from practitioners who have built the thing you're building are more reliable than review articles or AI-generated summaries. Note your sources.

**Understand before evaluating.**  
Work through the "understand the problem" steps before looking at specific products. Arriving at a product comparison with clear requirements prevents spec-sheet seduction.

**Record what you ruled out.**  
Documenting eliminated options (and why) is as valuable as documenting candidates. The ADR template asks for this. Build the habit here.

**Flag cross-dependencies when you find them.**  
Underwater systems are tightly coupled. When your strobe research reveals a constraint on your camera choice, write it down immediately and add a note to the relevant file.

**Research sessions, not research sprints.**  
A dated research log at the bottom of each file lets you know how old your findings are. Specs change. Products EOL. Date your entries.

---

## When Is Research "Done"?

Research for a given topic is done when:

1. You can fill in all rows of the Pugh matrix with real numbers (not estimates)
2. You know which requirements each candidate meets and fails
3. You've documented open questions that remain after research
4. You could explain your shortlist to someone else and defend why alternatives were eliminated

At that point, move to `hardware/electrical/engineering_workbook.xlsx` to run the trade study, then write the ADR.

---

*Files in this folder are research journals. Decisions live in `docs/decision_log/`.*
