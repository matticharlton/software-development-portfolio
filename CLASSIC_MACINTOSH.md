# Original Macintosh software, 1995–1996

These selected surviving Pascal implementations establish a programming history predating generative AI. They are historical evidence, not modern production recommendations. No historical Git activity has been fabricated.

## Featured source: Progress XCMD (August 1995)

[Entry point](classic_progress.pas) · [Supporting implementation](classic_progress_maincode.pas)

A native HyperCard external command with a separate implementation unit handling window events, property dispatch, numeric validation, cursor handling and custom progress rendering. The source uses Macintosh Toolbox calls, event records and window pointers.

## Featured source: ScrollCredits (July 1995)

[Extension](classic_scroll_credits.pas) · [Utility library](classic_hyperutilities.pas)

A parameterized native HyperCard extension with resource checks, dialog manipulation and scrolling behavior. Its utility library illustrates reusable supporting routines.

## Additional archival evidence

- [Dialog XCMD](classic_dialog.pas): native dialog callbacks, resource handling and return values.
- [3D Button Creator](classic_3d_button.pas): experimental QuickDraw offscreen rendering, PICT clipboard processing and bevel geometry. The original comments explicitly identify it as an early prototype.
- [TableMaker](classic_tablemaker.pas): a small historical HTML table generation utility, included for archival context rather than as a flagship sample.

The [provenance manifest](PROVENANCE.json) records original file dates and hashes. Publication copies normalize encoding, line endings and author attribution; the original archive remains untouched. These sources require historical toolchains and dependencies and have not been rebuilt on modern macOS.
