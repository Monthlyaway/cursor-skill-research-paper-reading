# Critical Reading Framework

Structured approach to evaluating a paper's strengths and weaknesses.
Use this after the comprehension pass (you understand what the paper does and claims).

## The Five Lenses

Evaluate every paper through these five dimensions. Each lens has specific questions.

### Lens 1: Contribution Clarity

*Is the contribution clearly defined and meaningful?*

- Can you state the contribution in one sentence?
- Is the contribution incremental (small tweak on existing method) or substantial (new paradigm, insight, or capability)?
- Does the paper clearly distinguish its contribution from prior work?
- Is the claimed contribution consistent with what the method actually does?

**Red flags**:
- Contribution is only "we achieve state-of-the-art" with no conceptual novelty
- Contribution list has 5+ items (likely inflated)
- The "novel" component is a standard technique applied to a new domain without new insight

### Lens 2: Method Soundness

*Is the method well-designed and well-justified?*

- Does each component have a clear motivation (not just "we found it works")?
- Are the design choices justified by analysis, not just ablation?
- Are there unstated assumptions? (e.g., assumes clean data, assumes specific distribution)
- Could a simpler method achieve similar results?
- Is the method reproducible from the paper alone?

**Red flags**:
- Many hyperparameters with no sensitivity analysis
- "We empirically found that..." without explanation of why
- Key implementation details in supplementary or code-only
- The method requires problem-specific tuning that isn't discussed

### Lens 3: Experimental Rigor

*Do the experiments actually support the claims?*

- Are the baselines fair? (Same backbone, same training data, same compute budget?)
- Are the datasets appropriate and diverse enough?
- Are the metrics standard and well-justified?
- Is the improvement statistically significant or within noise?
- Do ablations isolate the contribution from engineering tricks?

**Red flags**:
- Baselines are old or use different (weaker) backbones
- Only one dataset or one narrow setting
- No error bars / confidence intervals on noisy tasks
- Ablation removes multiple components at once
- The best result requires cherry-picking hyperparameters

### Lens 4: Presentation Quality

*Is the paper clear, honest, and well-organized?*

- Can a reader in the field understand the method from the paper alone?
- Are figures informative or decorative?
- Are limitations honestly discussed?
- Is the related work comprehensive and fairly positioned?

**Red flags**:
- Key details only in appendix
- Figures are low-resolution or hard to parse
- No limitation discussion
- Related work only cites to contrast ("unlike X, we..." for every citation)

### Lens 5: Impact & Generalizability

*Does this paper matter beyond its specific setting?*

- Does the insight generalize to other problems or domains?
- Is the method practical (compute cost, data requirements, ease of use)?
- Does it open new research directions?
- Would this change how practitioners approach the problem?

**Red flags**:
- Only works on one specific dataset / domain
- Requires prohibitive compute or data
- The insight is too tied to the specific architecture to generalize

## Evaluation Workflow

1. **After comprehension pass**: Score each lens as Strong / Adequate / Weak
2. **Identify the 2-3 most critical items**: These become your Strengths and Weaknesses sections
3. **Be specific**: "The ablation in Table 4 shows component X contributes +2.1 PSNR" is useful. "Good experiments" is not.
4. **Be constructive**: For each weakness, briefly note what would fix it

## Strength/Weakness Writing Guide

### Good strength examples:
- "Novel formulation of X as Y, which enables Z — this insight is likely applicable beyond the specific setting."
- "Comprehensive ablation (Table 3) isolates each component's contribution; the core module alone accounts for 70% of the improvement."
- "Honest limitation discussion in Section 5 acknowledges failure cases on highly occluded scenes."

### Good weakness examples:
- "Baselines use ResNet-50 while the proposed method uses Swin-L — the backbone gap may explain much of the improvement."
- "All experiments are on synthetic data; no real-world validation despite claiming practical applicability."
- "The training procedure requires a two-stage warmup (Section 3.4) that is not ablated — unclear if the improvement comes from the method or the training recipe."

### Bad examples (too vague):
- "Well-written paper" → Why? What specifically is clear?
- "Limited experiments" → Which experiment is missing? What would it test?
- "Interesting idea" → What makes it interesting? What does it enable?

## Quick Reference Card

| Dimension | Core Question | Key Check |
|-----------|--------------|-----------|
| Contribution | What's new and why? | One-sentence contribution test |
| Method | Is it sound? | Hidden assumptions check |
| Experiments | Do they prove the claims? | Baseline fairness check |
| Presentation | Is it clear and honest? | Limitations discussed? |
| Impact | Does it matter? | Generalizability beyond this setting |
