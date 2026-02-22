# ADR-XXX: [Decision Title]

<!--
📚 ARCHITECTURE DECISION RECORD (ADR) TEMPLATE

Use this template for each major architectural decision. Copy this file and rename it:
- ADR-001_Camera_Selection.md
- ADR-002_Lens_Selection.md
- etc.

ADRs are IMMUTABLE once written. If you change your mind, write a NEW ADR that 
supersedes this one. This creates an audit trail of your decision-making process.

WHY ADRs MATTER:
- Documents WHY you chose something (not just WHAT)
- Forces objective evaluation of alternatives
- Prevents "I forgot why I did that" 6 months later
- Shows portfolio-quality engineering thinking
- Makes trade-offs explicit and transparent
-->

**Status:** [Proposed / Accepted / Rejected / Superseded by ADR-XXX]  
**Date:** [YYYY-MM-DD]  
**Deciders:** [Your Name] - [Role: PM / Architect / Engineer]

<!--
Status values:
- Proposed: Draft, under consideration
- Accepted: Decision made, moving forward with this
- Rejected: Decided NOT to do this
- Superseded: Was accepted, but replaced by a newer ADR
-->

---

## Context

<!--
📚 LEARNING: Context explains the problem you're solving and constraints.

Answer these questions:
- What problem needs solving?
- What requirements drive this decision? (Reference specific REQ-XXX)
- What constraints exist? (budget, timeline, skills, availability)
- Why is this decision important/critical?
- What happens if we get this wrong?

Good context is specific and references requirements:
✅ "Need cameras with <5ms sync capability (REQ-SYNC-001) and >12MP resolution 
    (REQ-IMG-001) for photogrammetry at 1-3m subject distance"
    
❌ "Need good cameras"
-->

[Describe the problem, requirements, and constraints]

**Key Requirements Driving This Decision:**
- [REQ-XXX-001]: [Requirement description]
- [REQ-XXX-002]: [Requirement description]
- [NFR-XXX-001]: [Non-functional requirement]

**Critical Constraints:**
- Budget: [$ amount]
- Timeline: [Date constraint if applicable]
- Technical: [Compatibility requirements, etc.]

---

## Decision

<!--
💡 TIP: State the decision clearly and concisely.

One sentence answer: "We will use [CHOICE] for [PURPOSE]"
-->

[State your decision clearly]

**Selected Option:** [Option name/identifier]

---

## Options Considered

<!--
📚 LEARNING: List ALL alternatives you seriously evaluated.

For each option, document:
- Pros (strengths, advantages)
- Cons (weaknesses, limitations)
- Trade study score (from Pugh matrix in Excel)

Minimum 2 options, ideally 3-4. If you only have one option, you haven't 
done enough research!
-->

### Option A: [Name]

**Description:** [Brief description of this option]

**Pros:**
- [Advantage 1]
- [Advantage 2]
- [Advantage 3]

**Cons:**
- [Limitation 1]
- [Limitation 2]
- [Limitation 3]

**Cost:** $[Amount]

**Trade Study Score:** [Score from Pugh matrix] / 100

**Reference:** [Link to product page, datasheet, or research]

---

### Option B: [Name]

**Description:** [Brief description]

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

### Option C: [Name]

**Description:** [Brief description]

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

<!--
💡 TIP: If you have more options, add more sections. But be realistic - 
you can't deeply evaluate 10 options. Pick the top 3-4 most promising.
-->

---

## Rationale

<!--
📚 LEARNING: This is WHERE YOU EXPLAIN YOUR THINKING.

This section separates good ADRs from bad ones. Don't just say "Option A scored highest."
Explain WHY it's the right choice for THIS project:

- How does it address requirements better than alternatives?
- What trade-offs are you accepting and why are they OK?
- What data/evidence supports this choice?
- What expert opinions or research influenced you?
- Are there intangibles the Pugh matrix didn't capture?

Good rationale is persuasive and evidence-based.
-->

[Explain WHY you chose this option over the alternatives]

**Key Factors:**

**1. [Factor Name]**
- [How chosen option excels in this area]
- [Why this factor matters for this project]

**2. [Factor Name]**
- [Explanation]

**3. [Factor Name]**
- [Explanation]

**Trade-offs Accepted:**
- [What you're giving up by choosing this]
- [Why that's acceptable for this project]

**Supporting Evidence:**
- [Reference to trade study data]
- [Citations to research papers, expert opinions, etc.]

---

## Consequences

<!--
📚 LEARNING: Every decision has consequences - both positive and negative.

Be honest about both! This helps you:
1. Validate the decision (do positives outweigh negatives?)
2. Plan for risks (know what could go wrong)
3. Communicate trade-offs to stakeholders (or future you)

Categories:
- Positive: What this enables, problems it solves
- Negative: What constraints this creates, flexibility lost
- Risks: What could go wrong, mitigation strategies
-->

### Positive Consequences

**What This Enables:**
- [Capability 1]
- [Capability 2]
- [Problem solved]

**Benefits:**
- [Benefit to cost]
- [Benefit to schedule]
- [Benefit to quality]

### Negative Consequences

**Constraints Created:**
- [Limitation 1 - e.g., "Locked into proprietary ecosystem"]
- [Limitation 2 - e.g., "Increased complexity in housing design"]

**Flexibility Lost:**
- [What future options this closes off]
- [What we can't change later without rework]

### Risks & Mitigation Strategies

| Risk | Probability | Impact | Mitigation |
|:---|:---|:---|:---|
| [Risk description] | [Low/Med/High] | [Low/Med/High] | [How to prevent/handle] |
| [Risk 2] | | | |
| [Risk 3] | | | |

<!--
Example risk:
| 15MP resolution insufficient for reconstruction | Medium | High | Validate early with test captures, keep Option C as backup |
-->

---

## Validation Plan

<!--
📚 LEARNING: How will you PROVE this decision was correct?

List specific tests or experiments that will validate your choice.
Reference test cases from your test plan (TC-XXX).

This section prevents "hope-driven development" - you're not hoping it works,
you're planning to VERIFY it works.
-->

**How We'll Verify This Decision:**

- [ ] **[Test Name]** (`TC-XXX-001`)
  - **Procedure:** [How to test]
  - **Pass Criteria:** [Measurable success criteria]
  - **Timeline:** [When to test - e.g., "During prototype phase"]

- [ ] **[Test Name]** (`TC-XXX-002`)
  - **Procedure:** [How to test]
  - **Pass Criteria:** [Success criteria]
  - **Timeline:** [When]

- [ ] **Cost Validation**
  - Verify actual procurement cost matches estimate
  - Pass Criteria: Within ±10% of estimated cost

**Rollback Plan:**
If validation fails: [What's your backup plan? Switch to Option B? Redesign?]

---

## References

<!--
💡 TIP: Link to all supporting materials. This helps you (and others) 
understand your decision later.
-->

**Trade Study:**
- Pugh Matrix: `hardware/electrical/engineering_workbook.xlsx` → Sheet: [Name]
- Scoring Criteria: [Link to criteria definition]

**Requirements:**
- `01_Requirements.md` → [Specific requirement IDs]

**Research:**
- `/research/[filename].md` → [Relevant research notes]
- [External links to datasheets, papers, forum posts]

**Related Decisions:**
- [Link to related ADRs that this depends on or affects]

---

## Approval & Sign-Off

<!--
For solo projects, this is you committing to yourself.
For team projects, this would be actual stakeholder approvals.
-->

**Approved By:**
- [ ] Product Manager (You)
- [ ] Systems Architect (You)
- [ ] [Relevant Engineer Hat] (You)

**Approval Date:** [YYYY-MM-DD]

**Next Review:** [When to revisit this decision - e.g., "After prototype testing"]

---

## Update History

<!--
Track changes to this ADR over time. ADRs shouldn't change much after acceptance,
but you might update status or add validation results.
-->

| Date | Change | Reason |
|:---|:---|:---|
| [YYYY-MM-DD] | Created ADR | Initial draft |
| [YYYY-MM-DD] | Status → Accepted | Trade study complete, decision finalized |
| [YYYY-MM-DD] | Added validation results | Prototype testing complete |

---

## Superseded By

<!--
If this decision is later changed, link to the new ADR here.
NEVER delete old ADRs - they're part of your decision history!
-->

**Status Update:**  
[If superseded] This decision was replaced by [ADR-XXX: Title] on [Date].  
Reason: [Why decision changed]

[If still active] This decision remains active.

---

<!--
📚 FINAL LEARNING NOTES - WRITING GOOD ADRs

**DO:**
✅ Write ADRs contemporaneously (when you make decision, not weeks later)
✅ Be honest about trade-offs and risks
✅ Reference objective data (trade study scores, test results)
✅ Make it readable by someone else (or future you)
✅ Keep ADRs focused (one decision per ADR)

**DON'T:**
❌ Write ADRs after the fact to justify existing work
❌ Hide negative consequences or risks
❌ Make decisions based only on gut feel (back it up with data!)
❌ Delete or heavily edit ADRs after acceptance
❌ Write novels (be thorough but concise)

**REMEMBER:**
ADRs are your evidence of engineering thinking. In interviews or portfolio 
reviews, you can show these and say:

"I systematically evaluated 4 alternatives using a weighted scoring matrix,
selected Option A because it best balanced cost, performance, and risk,
and validated the decision through prototyping."

That's senior engineering credibility!
-->
