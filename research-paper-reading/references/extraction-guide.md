# Extraction Guide: Finding the Core Insight

The hardest part of reading notes is extracting the core insight — the one idea that makes the paper work.
This guide provides concrete techniques.

## Why Core Insight Extraction Matters

Most paper summaries fail because they describe the method procedurally ("first they do X, then Y, then Z") without capturing WHY the method works. The core insight is the conceptual leap — the reason this approach succeeds where others failed.

## Technique 1: The "Why Does This Work?" Test

After reading the method, ask:
1. What would happen if I replaced this with the simplest possible baseline?
2. What specific thing would break?
3. The answer to "what would break" points at the core insight.

**Example**:
- Paper: NeRF
- Simplest baseline: Directly predict color from (x, y, z) coordinates
- What breaks: Can't represent high-frequency details
- Core insight: Positional encoding maps low-dimensional inputs to high-dimensional space, enabling MLPs to learn high-frequency functions

## Technique 2: The "Explain to a Colleague" Test

Imagine a colleague who knows the field but hasn't read this paper. They ask: "What's the key idea?"

Rules:
- You have 30 seconds
- No equations allowed
- No jargon that requires further explanation

If your explanation starts with "They have this architecture where..." you're describing procedure, not insight.
If it starts with "The key idea is that..." you're on the right track.

**Example**:
- Bad: "They use a transformer with cross-attention between image features and 3D query points, followed by a differentiable renderer..."
- Good: "The key idea is that you can treat 3D reconstruction as set prediction — instead of building a 3D volume, you directly predict a set of 3D points by querying an image with learnable 3D coordinates."

## Technique 3: The Abstraction Ladder

Start from the most concrete description and climb up:

1. **Implementation**: "They add a skip connection from layer 3 to layer 7"
2. **Mechanism**: "They reintroduce early spatial features at a later stage"
3. **Design principle**: "They preserve fine-grained spatial information through the bottleneck"
4. **Insight**: "Standard bottleneck architectures lose spatial details needed for dense prediction; explicit information shortcuts solve this"

The core insight lives at level 3-4. Most summaries get stuck at level 1-2.

## Technique 4: The "What's New vs. What's Standard" Filter

List all components of the method. Mark each as:
- **Standard**: Used in prior work, not the paper's contribution (e.g., ResNet backbone, cross-entropy loss)
- **Novel**: Introduced or significantly modified in this paper
- **Critical novel**: Novel AND the paper would not work without it

The core insight is the conceptual principle behind the critical novel components.

## Technique 5: Read the Introduction Backwards

Authors often bury the insight in the introduction, surrounded by motivation and context:

1. Find the paragraph that starts with "In this paper, we propose..."
2. Read the 2-3 sentences before it — this is usually where the insight/observation lives
3. Read the contribution list — the first contribution is usually closest to the insight

The contribution list tells you WHAT they did. The sentences before it tell you WHY — that's the insight.

## Common Pitfalls

| Pitfall | Example | Fix |
|---------|---------|-----|
| Describing architecture instead of idea | "They use a U-Net with attention" | Ask: WHY a U-Net with attention? What principle does it embody? |
| Listing components instead of insight | "The method has three modules: A, B, C" | Ask: What do these modules achieve together that no single module could? |
| Confusing novelty with insight | "This is the first to use X for Y" | "First" is a claim of novelty, not an insight. WHY does X work for Y? |
| Over-abstracting | "They use learning to solve the problem" | Too vague. What specific aspect of learning? What prior approaches missed? |

## Verifying Your Extraction

A good core insight satisfies all of:
- [ ] It's falsifiable (you could imagine it being wrong)
- [ ] It's specific to this paper (doesn't apply to all papers in the field)
- [ ] It explains WHY the method works, not just WHAT the method does
- [ ] A domain expert would find it non-obvious or at least non-trivial
- [ ] It can be stated without equations or architecture diagrams
