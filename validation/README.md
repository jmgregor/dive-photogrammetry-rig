# /validation — Validation Artifacts

<!-- ============================================================
     WHAT THIS FOLDER WILL CONTAIN:
     
     Validation artifacts generated during Phase 1 (Detailed Design)
     and Phase 2 (Build & Test). This folder is currently a stub.
     
     ⛔  BLOCKED until: All ADRs accepted + architecture documents
         filled in + first prototype built.
     
     WHY THIS FOLDER EXISTS NOW:
     Naming it early establishes where validation artifacts live.
     Some ADRs already specify validation plans — those plans
     will eventually produce files that land here.
     ============================================================ -->

**Current Status:** 🔴 Stub — not yet active  
**Unblocked By:** ADR acceptance + first prototype  
**Seeds From:** Validation plans in `docs/decision_log/ADR-*.md` and `docs/09_Test_Plan.md`

---

## Planned Contents

<!-- This is a preview of what goes here — not prescriptive.
     Structure will evolve as you learn what validation actually requires. -->

```
/validation
├── README.md                    ← this file
│
├── /sync_characterization       ← ADR-004 validation
│   └── [test results when ready]
│
├── /optical_calibration         ← ADR-001, ADR-002 validation  
│   └── [calibration outputs when ready]
│
├── /pressure_tests              ← ADR-005, ADR-006 validation
│   └── [housing pressure test logs when ready]
│
├── /photogrammetry_benchmarks   ← end-to-end system validation
│   └── [reconstruction quality metrics when ready]
│
└── /field_tests                 ← Phase 2 dive logs + outputs
    └── [dive session results when ready]
```

---

## How Validation Plans Get Here

Each ADR you write includes a validation plan — a description of how you'll verify the decision was correct. Those plans are the seeds for this folder's structure.

When you're ready to run a validation:

1. Find the relevant ADR's validation plan
2. Create a subfolder here matching the test type
3. Document your test procedure (inputs, setup, expected outcome)
4. Record actual results
5. Update the ADR status to reflect validation outcome

The formal test plan lives in `docs/09_Test_Plan.md`, which is itself blocked until ADRs are accepted.

---

## When to Come Back Here

Return to this folder when:

- [ ] You've completed your first hardware prototype
- [ ] At least one ADR has a concrete validation plan ready to execute
- [ ] `docs/09_Test_Plan.md` is unblocked and being filled in

---

*This folder grows with the project. For now, the work is in `/research` and `docs/decision_log/`.*
