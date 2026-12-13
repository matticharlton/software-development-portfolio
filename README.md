# Madison Charlton

**Software development · Applied AI · Product delivery · Commercial automation**

Toronto, Canada | they/she

I develop working software across mobile applications, automation and applied AI research. My experience combines commercial ownership, rapid product delivery, technical investigation and a documented programming history dating to 1995. Contemporary development uses AI-assisted tools.

## Start here — evidence for technical hiring

| Evidence | What to inspect |
| --- | --- |
| **AI reliability and research infrastructure** | [KNIGHTSHIFT technical case study](KNIGHTSHIFT.md) · 137/137 assertions in each of two isolated runs |
| **Three released Apple apps** | [Engineering case studies and validation](PRODUCT_ENGINEERING.md) · [App Store portfolio](https://apps.apple.com/ca/developer/madison-charlton/id6830936505) |
| **Python data quality and automation** | [Corpus preparation implementation](corpus_clean.py) · [Five runnable smoke tests](test_corpus_clean.py) |
| **Swift audio mathematics** | [Note math implementation](NoteMath.swift) · [Eight runnable checks](NoteMathSmokeTests.swift) |
| **Commercial publishing infrastructure** | Automated workflows supporting 3,000+ distributed titles and approximately CAD $500K in cumulative sales (self-reported business figures). |
| **Independent AI research** | [Selected deposited research](#selected-independent-ai-research) |
| **Original pre-AI programming** | [Selected historical source and provenance](CLASSIC_MACINTOSH.md) |

## Featured system: KNIGHTSHIFT

[![KNIGHTSHIFT — verification-constrained AI systems; 137/137 assertions passed in each of two isolated runs.](KNIGHTSHIFT-overview.png)](KNIGHTSHIFT.md)

**A working AI reliability system, not merely a generation pipeline.** Independent project design and AI-assisted development, with explicit evidence checks, controlled failure handling and reproducible test outcomes. The existing regression suite passed **137/137 assertions in each of two isolated runs**, with identical captured log hashes. [Read the technical showcase: architecture, failure demonstrations and evidence →](KNIGHTSHIFT.md)

## Shipped products

| Product | Problem and technical scope | Release |
| --- | --- | --- |
| **Tapane** | Acoustic sensing, calibration, mobile audio processing and handling uncertain readings | [App Store](https://apps.apple.com/ca/app/tapane-propane-tank-level/id6846611772) |
| **Kertwang** | Real-time pitch analysis, instrument tuning and audio utilities | [App Store](https://apps.apple.com/ca/app/kertwang-instrument-tuner/id6843818326) |
| **CLOWNSOURCED!** | Consumer game design, native Swift development, Game Center and in-app purchases | [App Store](https://apps.apple.com/ca/app/clownsourced/id6843201071) |

[Architecture, design decisions and recorded test evidence →](PRODUCT_ENGINEERING.md)

## Runnable work samples

**Python:** The BookForge corpus-preparation component repairs Unicode, removes repeated page furniture, classifies non-prose pages, handles dehyphenation and reflows extracted text. It returns processing statistics alongside the resulting text. No customer or private corpus data is included.

    python3 -m unittest -v test_corpus_clean

**Swift:** The Kertwang note-math component implements MIDI note parsing, enharmonic notation, frequency conversion and equal-temperament pitch calculations.

    swiftc NoteMath.swift NoteMathSmokeTests.swift -o /tmp/note-math-test
    /tmp/note-math-test

Both sample test sets passed locally on December 13, 2026. They use synthetic fixtures and do not establish comprehensive production accuracy.

## Selected independent AI research

- [Greedy Prompt Compression: Diagnosis, Prognosis, and a Cure](https://doi.org/10.5281/zenodo.21683391) — empirical and theoretical analysis of greedy compression and a proposed repair.
- [We Forget It For You Wholesale](https://doi.org/10.5281/zenodo.21684096) — compositional failure of unlearning certificates under model merging.
- [Bounded Uncertainty Metrics Cannot Price Unbounded Confabulation](https://doi.org/10.5281/zenodo.21685412) — mathematical non-identifiability of regret severity from bounded uncertainty metrics.
- [No Event Horizon](https://doi.org/10.5281/zenodo.21684524) — empirical null result on decisive-fact influence within the tested Pythia configurations.
- [Consensus Collapse in Language Model Pretraining](https://doi.org/10.5281/zenodo.20548659) — formal analysis of source-conditioned disagreement; public record includes experimental code and technical notes.

These are deposited independent research works, not claims of peer-reviewed acceptance.

## Leadership and public accountability

- Elected director, Church-Wellesley Neighbourhood Association.
- [2024 Toronto Centre Community Builder Award](https://www.chrismoise.ca/holiday_banquet_2024).
- [Church-Wellesley Village neighbourhood street signage](https://torontocentreprojects.ca/projects/church-wellesley-village-neighbourhood-branded-street-signs): credited design work.

I combine technical problem-solving with entrepreneurial responsibility and public-facing project delivery.

## Historical evidence

The [classic Macintosh collection](CLASSIC_MACINTOSH.md) features original Pascal source from 1995 onward, including native HyperCard extensions and Macintosh Toolbox programming. It is deliberately secondary to the contemporary technical evidence above.

## Scope and attribution

This is a curated employment portfolio, not a dump of private or commercial codebases. Modern software is developed with AI assistance. Historical samples retain original technical content and copyright dates, with encoding, line endings and current author attribution normalized for publication. See [provenance](PROVENANCE.json). Rights are reserved unless otherwise stated. Existing app marketing, privacy and support pages are independent of this repository.
