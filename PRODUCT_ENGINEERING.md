# Shipped products: architecture and validation

## Tapane — acoustic sensing

**Problem:** Estimate remaining propane with a phone microphone without claiming an exact measurement.

**Architecture:** AVFoundation input is separated from TapaneCore processing. Core modules cover tap detection, feature extraction, sweep analysis, session handling and tank geometry. The interface includes calibration, unclear-sweep handling, history and reminders.

**Validation:** Local development logs dated December 12, 2026 show a passing 18-test suite and a separate passing 23-test suite, each with zero reported failures, plus 19 passing UI tests. UI coverage includes onboarding, reading flows, unclear sweeps, purchase/restore, calibration, history, reminders, privacy navigation and widget rendering. These are software behavior tests, not independent certification of physical measurement accuracy or the App Store binary.

[Released app](https://apps.apple.com/ca/app/tapane-propane-tank-level/id6846611772)

## Kertwang — real-time audio analysis

**Problem:** Provide musicians with accessible, instrument-aware tuning.

**Architecture:** AVFoundation input, a sample ring buffer and analysis pipeline are separated from pitch tracking and note mathematics. The core includes YIN pitch detection, harmonic refinement and instrument mappings. The public sample is the note-mathematics component, not the proprietary detection engine.

**Validation:** A local December 5 development log records a 21-test passing suite. The separate [Swift sample](NoteMath.swift) and [portfolio smoke tests](NoteMathSmokeTests.swift) are independently runnable:

    swiftc NoteMath.swift NoteMathSmokeTests.swift -o /tmp/note-math-test
    /tmp/note-math-test

Eight checks passed locally on December 13, 2026. They cover note parsing, enharmonic notation, reference pitch, octave ratios, nearest-note mapping and invalid input.

[Released app](https://apps.apple.com/ca/app/kertwang-instrument-tuner/id6843818326)

## CLOWNSOURCED! — interactive consumer software

A shipped Swift game incorporating interactive game mechanics, original creative assets, Game Center leaderboards and optional purchases. The product demonstrates delivery across software, visual design, platform integration and release workflows.

[Released app](https://apps.apple.com/ca/app/clownsourced/id6843201071)

## Scope

The production codebases are private. These architectural descriptions are based on local source inspection. Current development uses AI-assisted tools; portfolio smoke tests are supplemental verification rather than comprehensive production test suites.
