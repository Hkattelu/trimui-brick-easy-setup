# Private offline startup probe

`Prepare-OfflineProbe.ps1` targets the verified purchased DDD SWF revision with
SHA256 `595142a1136f286e1d76913722b46bf7dd207a5a326fe174170feab90325b4e0`.
It uses the existing AIR-library preparer to preload the caller's original
ActionScript dependencies, then changes four instruction bytes on the bootstrap
branch taken when native Steam initialization fails. That branch retains its
false initialization result and null `Steamworks.current`; the exit call is
replaced with stack cleanup. The successful-initialization ownership-check branch
is unchanged. No Steam response or ownership result is fabricated.

```powershell
./Prepare-OfflineProbe.ps1 -GameFile $purchasedSwf -OutputFile $privateOutputSwf
```

Create the private output directory first. It must be outside the installation
and this source package. The script refuses unknown input revisions, existing
outputs and paths through junctions or symbolic links. Both the intermediate
`.air-input.swf` and final SWF contain purchased content; keep them private.
Only this helper source belongs in a distributable package.

The game already selects `DummyAchievementDispatcher` and `DummyScoreDispatcher`
when Steam is unavailable. Its Steam adapters are created only on the nonnull
branch. Static inspection found no other native Steam access outside the mapped
bootstrap and adapters; it cannot exclude reflection. The constructor's missing
Steam diagnostic does not exit, but the alternate analytics/error-reporting paths
remain in place. These paths still need runtime verification.

This is a Ruffle probe: its existing `ExtensionContext` stub lets the original
wrapper report native initialization as unavailable. A runtime that throws while
constructing that wrapper would need additional compatibility work. Steam
achievements, leaderboards, overlays and cloud are not provided here. Reaching a
title screen would not establish gameplay, local-save reliability or a finished
PortMaster port.

Preparation checks verified that preloading preserves every original movie-body
byte and that only offsets 28219152 through 28219155 differ from the preloaded
movie. The resulting private probe SHA256 is
`f50cc4a7e2539b661dc0243377dd8e73617248dde9a4026a550b5be4655bc7d5`.
The original installed file retained its hash.

## Desktop startup check

Private run `20261024-230617-562` used official Ruffle nightly-2026-10-24,
OpenGL and AIR mode with an isolated profile and muted audio. It reported
`STEAMWORKS API is NOT available!`, reached new-user/save-loading events and
`[Starling] Initialization complete.`, and did not report a call to the native
application exit stub. The owned 40-second test closed with exit code 0; the
private SWF retained the hash above. These observations establish startup
progression with unavailable Steam, not a successful gameplay test.

The Ruffle window was not visually inspected because its app-access prompt had
timed out during the preceding fixture test. No input was sent. Brick execution,
visible offline rendering, gameplay, sound and local-save reliability remain
unverified. The analytics trace still mentions Flurry events; its native extension
is unavailable in this runtime, and these logs do not establish delivery.
