# Attack hitch investigation — October 26, 2026

Himan explicitly prioritizes fixing attack frame drops before packaging. The
accepted baseline is runtime `3cd3864f...` / source `f03027e8...`: original audio
with float accumulation, the merged renderer, and the persistent quick-quit entry.
He confirmed that static and physical Start+Select exit are fixed. Attack
smoothness remains unaccepted. Preserve those fixes and the canonical human save.

## Reproduction and attribution

The completed human session `run-20261026-140536-18208` has a 376.178 ms maximum
tick after startup. Input edges alone do not identify individual attacks. Native
copied-save diagnostics reproduced long ticks with an active enemy. In one run,
the maximum tick was 374.701 ms while maximum pipeline preparation was 5.522 ms
and texture upload was 6.108 ms. These aggregate bounds do not isolate a cause.

A private, reversible movie probe adds three timestamps and a trace to Starling
`nextFrame`. All original instructions, constants and other method bodies remain
unchanged. Whole-file reversal and parsed-ABC identity checks pass. It separately
measures `advanceTime` and `render`; these overlap runtime tick and Stage3D work
and are neither CPU time nor presented frame rate. No game bytes are included here.

The repeatable copied-save run `batch-on-XXQWm57i` enters the next floor and sends
five right-shoulder presses three seconds apart. Source inspection confirms that
Right maps to Attack. The first press coincides with a 413.803 ms tick, including
134 ms in Starling advanceTime and 130 ms in Starling render. The longest input
dispatch in that interval is 0.775 ms. A substantial remainder follows the
completed Starling trace. Later press intervals also contain 100–127 ms advance
calls. This establishes a useful reproduction, not a fix or a causal diagnosis.

The sequence uses a fresh private copy of the latest human save, application
volume zero, a finite runtime and an owned-process watchdog. Canonical save
hashes are checked afterward. The accepted player installation is unchanged.

## Core phase timing probe

`core-timing.patch` applies after source `f03027e8a7f49a21b6c60bd5d0671c8abaa43074`.
It is diagnostic only. With `RUFFLE_DDD_CORE_TIMING=1` and
`ddd_core_timing=info`, it logs calls lasting at least 8 ms around AVM2 frame
execution, preload, post-frame callbacks, mouse/drag bookkeeping, garbage
collection, timers, stream updates and audio maintenance. Execution order and
collection policy are unchanged. Nested durations must not be added together;
unreported calls may still consume up to 8 ms each.

Source checkpoint: `040814eb8b8ee27b7d28ca51eada935c8a13ec0d`. The offline ARM64
dist build and 16-object dependency/version audit pass, with no new libraries.
Binary SHA-256: `afcc306336306dccd52cb7cb3cefb8b47582549a6d76af8b53a2a5247f99fe52`.
Patch reverse-application passes. Native phase attribution is pending at this
checkpoint. No performance improvement is claimed.
