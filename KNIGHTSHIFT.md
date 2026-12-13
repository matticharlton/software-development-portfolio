# KNIGHTSHIFT — verification-constrained AI research infrastructure

**AI orchestration · evaluation · reproducibility · artifact provenance**

## Problem

Generating a convincing document is not evidence that its claims are true. Autonomous research workflows must distinguish missing evidence, falsified hypotheses, incomplete experiments, unreliable citations and valid results. The same distinction matters in enterprise AI systems.

This is an independently developed, AI-assisted research infrastructure project. The recovered source version inspected for this case study is 1.12.0, dated October 12, 2026.

## Architecture

    Hypothesis and falsifier
       -> independent-role triage
       -> frozen experimental specification
       -> executable experiments and assessment
       -> evidence-bound draft
       -> mechanical and adversarial quality gates
       -> reproducibility and artifact certification
          | failed or insufficient evidence
          +-> reject, defer, or return to experimentation

The engine separates generation from assessment, combines deterministic checks with model-based review, verifies bibliographic records, records stage transitions in SQLite, and routes completion requests across providers. Numerical provenance, experiment specifications, artifact hashes and explicit gate verdicts make results inspectable. These mechanisms reduce classes of failure; they do not establish that every generated conclusion is true.

A revision protocol explicitly distinguishes cosmetic repairs from changes requiring new experiments, and can return weak results to experiment design. Missing evidence is not treated as a pass.

## Reproduced test evidence

On December 13, 2026, the archived revision suite was extracted into a temporary directory without credential files and run on Apple Silicon with a clean environment using Python 3.12 and NumPy. The existing suite completed **137/137 assertions successfully (exit code 0)**.

Representative positive and negative cases observed in the run:

| Condition | Expected and observed disposition |
| --- | --- |
| Declared values match frozen experimental specification | PASS |
| A threshold changes after preregistration | Critical flag |
| No frozen threshold available | DEFERRED |
| A numerical literal duplicates a bound value | Critical flag |
| Frozen abstract changes after certification | Critical flag |
| Venue evidence has no dated fetch | DEFERRED |
| Reproduction archive yields different values | Critical flag |
| Archive exists but has not been rerun | DEFERRED |
| Reproduction matches bit-for-bit | PASS |

This is a local regression-suite rerun, not an independent peer review or a benchmark against other research systems. It establishes tested behavior on the suite's fixtures, not universal hallucination detection, scientific validity or publication acceptance.

## Why this matters

- [Towards end-to-end automation of AI research](https://www.nature.com/articles/s41586-026-10265-5), Nature (2026), demonstrates the growing relevance and limitations of automated research.
- [CITECHECK](https://aclanthology.org/2026.groundlm-1.58/), 2026, examines retrieval-grounded citation verification.
- [Evaluation of possibly fabricated references in 500,000 science, engineering, and computing papers](https://pmc.ncbi.nlm.nih.gov/articles/PMC13732075/), PNAS (2026), documents reference-integrity failures in the scholarly record.

These are independent context for the problem, not comparative evaluations of KNIGHTSHIFT.

## Scope of this public case study

The engine, proprietary protocols, credentials, private experiment artifacts and manuscripts under review remain private. The verified test result is from the recovered source, not a claim that the complete application has been independently audited. Publicly deposited research examples are linked separately in [the portfolio](README.md).
