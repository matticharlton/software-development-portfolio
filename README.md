# Madison Charlton | Software & Applied AI Portfolio

**Independent software developer · Applied AI researcher · Technology entrepreneur · Toronto, Canada**

I build software that turns unconventional problems into working products: mobile applications, document and publishing automation, and experimental AI systems. My surviving original source code dates to 1995. My current development workflow uses AI-assisted tooling.

## Selected work at a glance

| Project | Evidence | What it demonstrates |
| --- | --- | --- |
| Commercial publishing automation | 3,000+ distributed titles, approximately CAD $500K in sales (self-reported business figures) | End-to-end workflow design, automation, commercial ownership |
| [Corpus preparation component](corpus_clean.py) | [Runnable tests](test_corpus_clean.py) | Python, text processing, data quality, reproducible validation |
| [Tapane](https://apps.apple.com/ca/app/tapane-propane-tank-level/id6846611772) | Live App Store product | Applied acoustics, mobile sensing, calibrated estimates |
| [Kertwang](https://apps.apple.com/ca/app/kertwang-instrument-tuner/id6843818326) | Live App Store product | Real-time audio analysis, instrument tuning, consumer UX |
| [CLOWNSOURCED!](https://apps.apple.com/ca/app/clownsourced/id6843201071) | Live App Store product | Interactive software, release ownership, Game Center, in-app purchases |
| Independent AI research | Selected DOI-linked publications below | Experimental design, mathematical reasoning, model evaluation |
| [Classic Macintosh source archive](CLASSIC_MACINTOSH.md) | Original Pascal source, 1995–1996 | Event-driven programming, graphics, native extension interfaces; predates generative AI |

[Apple developer portfolio](https://apps.apple.com/ca/developer/madison-charlton/id6830936505)

## Technical work sample: corpus preparation

The selected component from my BookForge project turns extracted page text into prose suitable for further analysis. It repairs Unicode, removes repeated page furniture, classifies non-prose pages, handles line-ending hyphenation, reflows text and filters low-quality paragraphs. It produces processing statistics as well as text. No private manuscripts or customer data are included.

Run the standalone smoke tests (Python 3.9+; standard library only):

```sh
python3 -m unittest -v test_corpus_clean
```

The included portfolio tests use synthetic fixtures. They check five basic behaviors; they do not constitute comprehensive validation of extraction accuracy or production performance. The component is separate from my commercial production system.

## Selected independent AI research

- [Greedy Prompt Compression: Diagnosis, Prognosis, and a Cure](https://doi.org/10.5281/zenodo.21683391)
- [We Forget It For You Wholesale](https://doi.org/10.5281/zenodo.21684096)
- [Bounded Uncertainty Metrics Cannot Price Unbounded Confabulation](https://doi.org/10.5281/zenodo.21685412)

These are deposited independent research works, not claims of peer-reviewed acceptance.

## Leadership and public accountability

- Elected director, Church-Wellesley Neighbourhood Association.
- [2024 Toronto Centre Community Builder Award](https://www.chrismoise.ca/holiday_banquet_2024).
- [Church-Wellesley Village neighbourhood street signage](https://torontocentreprojects.ca/projects/church-wellesley-village-neighbourhood-branded-street-signs): credited design work.

I bring technical problem-solving together with entrepreneurial responsibility and public-facing project delivery.

## Scope and attribution

This repository is an intentionally curated technical portfolio, not a dump of private or commercial codebases. Modern software is developed with AI assistance. Historical samples retain original technical content and copyright years, with encoding, line endings and current author attribution normalized for publication. No historic Git activity has been manufactured. See [provenance manifest](PROVENANCE.json). Rights are reserved unless otherwise stated. Existing app marketing, privacy and support pages are independent of this repository.
