# Bounded gamepad queue experiment

Status: the helper's seven focused unit tests pass, the original timing fixture
compiles, and the complete ARM64 desktop candidate builds. It is preserved
separately from the AMF-only runtime and has not been installed or tested on the
Brick. No input-feel or performance improvement is claimed.
The AMF-only baseline has since completed the native fixture measurement below;
the queue candidate remains unselected.

An actual-game trace now confirms that a short Down press can produce repeated
menu moves. The existing one-edge queue candidate does not address all of that
behavior. A built-in NullAudio comparison reproduced the failure. A separate
runtime with bounded draining and tick/render timings is being built; its build
and hardware validation remain pending. See the measurements below before
selecting a runtime policy.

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

## ARM64 candidate build

The patch was applied privately after the AMF-only runtime was preserved. Its
source commit is `02b686fd66579fcfadad4e7aaeead66f26c7e9db`, based on AMF-only
commit `c0b4f51e5494cac1262181327e045779f86177e2`. With Rust 1.99.1, the existing
cross toolchain and two jobs, this command completed on October 25, 2026:

```sh
cargo build --locked --release -p ruffle_desktop --features jpegxr,fontconfig-dlopen --target aarch64-unknown-linux-gnu
```

The separate `ruffle-amf-input-candidate` executable is 44,119,032 bytes with
SHA-256 `64d983f30b9cff85cafd8db5d3b8a93796144f8bd01e0dd30835c7bb56104438`.
The ELF check covered 16 objects, found no missing dependencies or symbol
versions, and required no additional libraries. It remains dependent on the
isolated GLIBC 2.39 runtime. No RPATH/RUNPATH was present. This is the optimized
release profile, not upstream's full-LTO distribution profile.

The build and dependency checks do not execute ARM code, verify dynamic loads
or graphics, or establish input correctness on the Brick. The AMF-only binary
remains preserved for the comparison below; the candidate is not selected by
the ordinary launcher or installer.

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

## Native baseline measurement — October 25, 2026, 12:19 EDT

The Brick ran this fixture with the AMF-only dist runtime `7add99d7...` described
in [the AMF notes](../ruffle-amf/README.md). R-shoulder, D-pad-right and a longer
R-shoulder press produced six ordered key-39 edges and matching releases, with
23, 21 and 73 held `ENTER_FRAME` events. Actual evdev event-time holds were about
365, 341 and 1201 ms. Guard and timestamp work extended the nominal sleeps, so
the first two phases did not validate true 150 ms taps.

Across 74 periodic markers, the fixture executed about 60 `ENTER_FRAME` events
per second. The six raw-event-timestamp-to-Flash-trace delays were
2.333–29.438 ms. These measure software event delivery and Flash execution,
not presented FPS, physical input feel or DDD responsiveness. Child and parent
returned 0, the display mount was released, and NX Redux returned. The user
reported a black upper third and white lower area during the fixture, then
confirmed the physical screen showed NX afterward. The fixture's display
remains unresolved and the traces do not establish visual success.

## Device comparison still required

### Actual DDD menu trace — October 25, 2026, 13:56 EDT

A temporary, reversible trace in ButtonMenu recorded one fresh Down followed by
four repeats: selection `0 → 1 → 2 → 0 → 1 → 2`. The native press lasted
161.028 ms. The Gilrs `Original event` read trace recorded its press 355.946 ms
after the embedded raw-event timestamp and its release 1324.652 ms after that
edge's timestamp. Those reads were 1129.734 ms apart. These are raw-to-Gilrs-read
measurements, not timestamps after conversion or dispatch to the player. The
first repeat followed the fresh move by only 5.544 ms of wall time as the game's
fixed-step loop caught up.

This explains how a short tap can cycle through multiple menu options. It does
not establish the exact sequence of the earlier untraced run. The early captured
frame still showed Resume; the trace establishes logical selection changes,
not the time those changes reached the physical display. The separate unsigned
[Up-wrap correction](../../offline/MENU-UP-WRAP.md) does not fix these repeats.

The existing candidate skips ignored events but still dispatches at most one
converted edge before a tick. It can remove an ignored-event polling delay,
but cannot prevent the repeats already generated during the first catch-up.
Bounded draining before the tick and measurements of tick/render work are the
next experiments; a separate diagnostic build is pending. No new runtime policy
has been selected or verified on hardware.

The two-minute diagnostic ended through its owned deadline, returned status 130
in child and parent, released the Weston mount, restored the exact ordinary
movie/launcher/manifest on-device, and returned to NX. Audio settings were unchanged.

### Built-in NullAudio comparison — October 25, 2026, 14:35 EDT

Private run `run-20261025-143538-9760` used the same AMF-only dist runtime and
menu trace with a run-local ALSA configuration naming a nonexistent hardware
card. The log confirmed `Unable to create audio device: Failed to get default
output config`, retaining Ruffle's built-in NullAudioBackend. This differs from
an active ALSA `type null` stream. The recovery-shim preload, mappings, profile,
window and tracing options stayed unchanged.

The movie also needed the existing five-byte silent-logo patch: its startup
deadline changed from 500 to 2660 ms, then it returned before creating the logo
sound. Otherwise the original sound-position gate could stall under NullAudio.
The warmed menu trace was unchanged. This startup difference prevents describing
the whole run as a single-variable movie comparison.

The Down hold was 160.685 ms. Its raw-to-Gilrs-read delays were 269.123 ms for
press and 1322.438 ms for release, with a 1214.000 ms read span. The menu again
recorded one fresh move and four repeats: `0 → 1 → 2 → 0 → 1 → 2`. The final
captured Pause frame highlighted Exit Dungeon. Disabling audio-device
initialization therefore did not resolve the observed selection failure; this
does not establish that audio has no performance cost.

The 120-second deadline returned 130 in child and parent, released the Weston
mount and owned processes/sockets, restored the exact ordinary movie, launcher
and manifest, passed all 461 manifest checks, and returned to NX. Audio listening
remains deferred. These traces and captures do not measure physical input feel,
display latency or presented FPS.

### Further runtime comparison

The measurement above used only the baseline, without the queue candidate.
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
