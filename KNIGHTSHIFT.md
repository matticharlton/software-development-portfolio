# KNIGHTSHIFT | AI reliability in practice

**Madison Charlton · System designer and independent developer · AI-assisted implementation**

![KNIGHTSHIFT: 137 of 137 regression assertions passed in each of two isolated runs, with matching captured log hashes.](KNIGHTSHIFT-overview.png)

## Executive brief

**The problem:** Generative systems can produce persuasive artifacts without sufficient evidence to justify their conclusions. In research, the cost of a polished but invalid result is high. In enterprise applications, the analogous problem is approving an unreliable AI-generated decision or artifact.

**My response:** I designed and built KNIGHTSHIFT, a verification-constrained research workflow in which generated work is assessed separately from its creation. Evidence requirements, deterministic and model-based checks, explicit failure dispositions, and reproducible artifacts are treated as parts of the system rather than afterthoughts.

**Demonstrated result:** The existing revision regression suite passed 137 of 137 assertions in two isolated local runs on December 13, 2026. Captured log hashes matched. This supports the behavior of the tested controls under their fixtures; it does not establish general scientific validity or production-scale performance.

[Recorded run summary](KNIGHTSHIFT-evidence.json) · [Back to full portfolio](README.md)

## 01 — System design

![Conceptual architecture: generate, verify, dispose; pass, defer and flag are distinct outcomes.](KNIGHTSHIFT-architecture.png)

KNIGHTSHIFT makes a distinction that is essential in high-consequence AI workflows: generating an artifact and establishing grounds to approve it are different responsibilities. The system incorporates persistent workflow state, verification against evidence, explicit failure handling and reproducibility checks. An unavailable prerequisite can prevent certification rather than being silently treated as success.

The diagram is deliberately conceptual: internal policies, precise decision logic, prompts, implementation topology and proprietary revision methods are not disclosed.

## 02 — Demonstrated behavior

![Three observed regression cases: evidence-consistent output passes, changed frozen thresholds are flagged, and unrerun reproductions are deferred.](KNIGHTSHIFT-failure-cases.png)

The existing suite includes deliberately defective and corresponding clean fixtures. Representative cases observed during the local reruns:

| Condition | Observed disposition |
| --- | --- |
| Declared values agree with the frozen specification | PASS |
| An experimental threshold is altered | Critical flag |
| Required frozen threshold is absent | DEFERRED |
| A certified field changes | Critical flag |
| Reproduced values disagree | Critical flag |
| Archive exists but has not been rerun | DEFERRED |
| Reproduction matches bit-for-bit | PASS |

The suite was run from the archived 1.12.0 source, dated October 12, 2026, in a temporary isolated environment with Python 3.12 and NumPy. Credential files were excluded. Both runs exited successfully, and the captured logs have identical SHA-256 hashes. The [sanitized evidence record](KNIGHTSHIFT-evidence.json) records the date, environment, counts and hashes; it is a self-reported local record, not third-party certification. The underlying suite and logs remain private.

## 03 — Relevance beyond academic research

| Enterprise requirement | Demonstrated design capability |
| --- | --- |
| AI evaluation and automated QA | Positive and negative regression fixtures, with explicit tested dispositions |
| Agentic workflows and failure handling | Multi-stage orchestration and persistent workflow state |
| AI governance and accountable review | Evidence requirements, provenance and documented decisions |
| Reliability and verification | Distinction between successful, defective and unevaluated artifacts |
| Applied research and experiment infrastructure | Reproducible evidence, controlled criteria and experimental assessment |

These capabilities are relevant to AI reliability, LLM evaluation, agentic systems, test automation and applied AI development. They are not a claim of deployment at enterprise scale, formal NIST compliance or any specific employer's endorsement.

Independent context:

- [NIST Generative AI Risk Management Framework Profile](https://doi.org/10.6028/NIST.AI.600-1) — trustworthiness and risk-management considerations across AI development and evaluation.
- [auticon technology project portfolio](https://auticon.com/our-work/) — AI implementation, data validation, test automation and R&D are documented consulting domains.
- [GitHub guidance on presenting technical projects to hiring managers](https://docs.github.com/en/account-and-profile/tutorials/using-your-github-profile-to-enhance-your-resume) — documentation and selected evidence make technical work inspectable.

## 04 — My contribution and boundaries

I established the research objectives, quality requirements, evaluation criteria and product direction, and developed the system with AI-assisted tooling. Iterative work on the engine was driven by real observed defects and a requirement to turn failure cases into verifiable controls. I can discuss the system's engineering decisions and demonstrate appropriate selected behavior in a mutually agreed written or asynchronous technical assessment.

The complete engine, implementation of its proprietary methods, prompts, credentials, private experiments, raw test logs and manuscripts under review are intentionally withheld. The public materials show what was built and what has been tested without transferring the underlying intellectual property. The observed tests do not prove universal correctness, hallucination elimination or peer-reviewed scientific acceptance. I do not claim an independent audit of the entire engine.

[Publicly deposited research and additional shipped products](README.md)
