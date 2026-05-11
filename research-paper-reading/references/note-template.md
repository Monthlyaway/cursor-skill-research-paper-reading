# Reading Note Template

Copy and fill this template when generating reading notes.

---

```markdown
# [Paper Title]

## Paper Identity

| Field | Value |
|-------|-------|
| **Title** | |
| **Authors** | |
| **Venue** | |
| **Year** | |
| **Link** | |
| **Code** | (if available) |

## TL;DR

> [One sentence: "This paper does X by Y to achieve Z."]

## Problem & Motivation

[Why does this paper exist? What specific gap or failure in prior work does it address?]

- **Problem**: [specific problem statement]
- **Why it matters**: [practical or scientific significance]
- **What's missing**: [what prior approaches fail to do]

## Core Insight

> **Key idea**: [The conceptual "aha" in 1-2 sentences — no equations, no implementation details]

[Optional: 2-3 sentences expanding on why this insight is non-obvious or powerful]

## Method

### Pipeline Overview

[One paragraph describing the overall approach. Reference the main figure if available.]

### Key Components

**Component 1: [Name]**
- *What*: [what it does]
- *Why*: [why it's needed]
- *How*: [how it works — keep concise]

**Component 2: [Name]**
- *What*:
- *Why*:
- *How*:

[Add more components as needed. Typically 2-4.]

### Training & Optimization

[Only non-trivial details: special losses, training tricks, critical hyperparameters]

## Key Results

### Result 1: [Claim it supports]

[Description of the result, comparison, and margin. Reference table/figure number.]

### Result 2: [Claim it supports]

[Description]

### Ablation Highlights

[Which design choices matter most? What happens when you remove them?]

## Strengths

1. [Specific strength with brief justification]
2. [Specific strength]
3. [Specific strength]

## Weaknesses & Limitations

1. [Specific weakness — what's the impact?]
2. [Specific weakness]
3. [Specific weakness]

## Connections

- **Builds on**: [Most direct ancestor work — what does this paper take from it?]
- **Differs from**: [Closest competing approach — what's the key difference?]
- **Enables**: [What future work does this open up?]

## Takeaways & Open Questions

### Takeaways
- [Concrete idea, technique to borrow, or lesson learned]
- [Another takeaway]

### Open Questions
- [What remains unclear?]
- [What would you ask the authors?]

### Follow-up Reads
- [Paper 1 from references worth reading next]
- [Paper 2]
```

---

## Template Usage Notes

- **Adapt depth**: For short papers (workshop, 4-page), collapse Method to one paragraph and skip Training & Optimization if trivial.
- **Confidence tags**: Append `[high]`, `[medium]`, or `[low]` to any section header to indicate how well the paper supports that section's content.
- **Multiple results**: Include 2-4 key results. More is noise; fewer may miss important evidence.
- **Connections minimum**: Reference at least 2 other works. If you can't, the paper may be poorly positioned or you need to read more.
