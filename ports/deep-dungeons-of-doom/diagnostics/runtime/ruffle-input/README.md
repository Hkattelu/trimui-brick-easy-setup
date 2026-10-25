# Bounded gamepad queue experiment

Status: the helper's seven focused unit tests pass and the original timing
fixture compiles. The candidate has not been applied to the active ARM64 build,
compiled as a complete desktop runtime, or tested on the Brick. No input-feel or
performance improvement is claimed.

## Proposed change

Ruffle's pinned desktop loop retrieves one Gilrs event before its player tick.
Gilrs commonly produces a button edge followed by a `ButtonChanged` event, which
the desktop ignores. The ignored event currently occupies an entire polling
iteration. The candidate scans at most 64 returned events, skips only events
that the existing conversion ignores, and stops as soon as it converts one
button press or release. All following events stay queued.

The patch adds `desktop/src/gamepad_queue.rs`, registers that module in
`desktop/src/main.rs`, and uses it in `MainWindow::about_to_wait`. The existing
button conversion, player-event handling, tick and render order remain in place.
The helper has no access to the player handler's Boolean result: a converted
edge ends the poll even if the player subsequently reports it was unhandled.
“Converted” means accepted by `gilrs_button_to_gamepad_button`, irrespective of
whether a particular command-line keyboard binding exists.

The target is upstream commit
[`159d7dbbca40bd475c8693df011b3dbf66213844`](https://github.com/ruffle-rs/ruffle/tree/159d7dbbca40bd475c8693df011b3dbf66213844).
The unmodified source identities are:

| File | SHA-256 |
| --- | --- |
| `desktop/src/app.rs` | `b23710dd69b1e009f56a7e6d75f276faf00383ad75cb32a6bdc33dcfd4ad621d` |
| `desktop/src/main.rs` | `019966ac05ab0ac1c217f3f026fd00683323040025a386a75ac4c880e7d3ff0d` |

Use `git apply --check bounded-gamepad-queue.patch` before applying it to a
separate checkout of that commit. Runtime changes retain Ruffle's MIT/Apache
licensing; the upstream license text is supplied at
[`../ruffle-amf/RUFFLE-LICENSE.md`](../ruffle-amf/RUFFLE-LICENSE.md).
The helper, tests and timing fixture are original source under this package's
MIT license. No purchased game content is included.

## Bounds and unchanged limitations

- FIFO button order and one converted transition per polling call are preserved.
  That does **not** guarantee a movie frame between a press and its release.
  Skipping an ignored-only iteration can shorten their separation. A game that
  polls held state can still miss a sufficiently short tap.
- Gilrs still performs its normal filters and automatic state updates in
  `next_event()`. Connection notifications remain ignored by Ruffle. The patch
  adds no disconnect reset, device arbitration, event timestamp retiming,
  synthesized button state, or forced frame.
- The 64-event bound limits calls to `next_event()`. Gilrs can itself discard
  raw events inside one call, so this is not a hard time or raw-event bound.
- The core tick and rendering can still dominate latency. This candidate
  addresses queue overhead, not game simulation or renderer performance.

## Mechanical checks

`gamepad_queue.rs` is exactly the module added by the patch, including its unit
tests. It has no external dependencies. Build the test executable outside this
source package:

```sh
rustc --edition 2024 --test gamepad_queue.rs -o /private/tmp/gamepad-queue-tests
/private/tmp/gamepad-queue-tests
```

All seven tests passed with Rust 1.99.1 on October 25, 2026. They cover ignored
and unsupported events, a queued short tap whose down/up remain in separate
polls, held/repeated events, opposite-direction release/press order, 64 ignored
events leaving the following edge queued, an edge at position 64 without a
65th fetch, and the empty queue. They test the actual helper, not a duplicate
implementation. The mock event converter represents the existing dispatch
boundary; it does not replace a complete runtime compilation or hardware test.

## Original timing fixture

`InputTimingProbe.as` records keyboard transitions and counts `ENTER_FRAME`
events while each watched key is held. `INPUT_UP` includes `had_down`,
`held_frames` and `held_ms`. A matched down/up with zero held frames reveals a
tap that no frame-polled state observer saw. `INPUT_REPEAT` records duplicate
downs without resetting the hold counter. A small display shows the latest
event and Left/Right held state; it generates no input and writes no saves.

Watched keys are arrows, Enter, Space and C. The trace's frame count measures
Flash frame events, not display presentation rate or perceived input feel.
Recording an event does not by itself prove the game used it correctly.

Compile `BuildInputTimingProbe.java` with JDK 17 or later and the existing FFDec
distribution (`ffdec.jar` plus `lib/*`) on its classpath. Run the builder with
this source directory, a new private output SWF outside the checkout, and
`playerglobal32_0.swc`. It rejects existing output and output inside the source
checkout. JDK 22.0.2 and the installed FFDec produced 2,472 bytes with SHA-256
`ede4132dc9f8a01a075bf8102429444e767d0a1629f2d440c3ca6e8528a85dd0`.
Generated SWFs, class files, binaries and raw logs remain private.

## Device comparison still required

Use the same runtime options and fixture for baseline and candidate, with an
owned test session and guarded event injection. Test several short durations
and offsets relative to the fixture frames, a one-second hold, and immediate
Left-to-Right reversal. Compare injected down/up counts with trace counts and
confirm every release clears state. Preserve the exact pulse durations and
check for repeats, dropped transitions and zero-frame holds; do not hide a
failed case by only reporting longer taps.

After the fixture, exercise the actual game's menu selection and attack/defend
with the same mappings and inspect the rendered result. Repeat under a relevant
loaded-game condition, because a trivial fixture does not reproduce DDD's
simulation cost. Physical input feel remains a human check. The initial
acceptance gate is preserved event order and no lost/stuck keys; any latency
claim additionally needs comparable measurements.
