# Ruffle shared-object reference experiment

Status: source patch reviewed and applicable; original regression movie builds.
The patched runtime has not been compiled or exercised. This is not a verified
save fix and is not installed on the Brick.

The pinned Ruffle nightly 2026-10-24 source creates a fresh object-reference map
for each top-level property in `deserialize_lso`. An AMF3 shared object can refer
to an earlier top-level Dictionary or object Vector. Those references therefore
become undefined even though their targets appeared earlier in the same file.
The private DDD save audit found eleven such references. Basic dungeon resume
worked, but that observation does not establish preservation of progression
collections. The audited collections were empty at that checkpoint.

`retain-lso-reference-map.patch` creates one map for each LSO and passes it to
the existing recursive deserializer for every body element. The map still ends
at the file boundary. No game save, original game file, or serialization format
is changed. The original source file is
[`core/src/avm2/amf.rs`](https://github.com/ruffle-rs/ruffle/blob/nightly-2026-10-24/core/src/avm2/amf.rs),
SHA-256 `d3c4e9a0ca6f20aad112c65153eff8238df4270598ce3943a8c5d87cf61ead9b`.
The upstream license is retained in `RUFFLE-LICENSE.md`.

## Original regression movie

`AmfReferenceProbe.as` contains no game assets or game code. On its first run it
writes nonempty Dictionary and Vector values under two top-level aliases, plus
an array alias within a single root as a control. On restart it checks both
values and object identity, without overwriting the saved fixture.

Compile the Java builder with JDK 17 or later and the existing FFDec distribution
on its classpath (`ffdec.jar` plus `lib/*`). Run `BuildAmfReferenceProbe` with
three arguments: this source directory, a new output SWF path outside the source
checkout, and `playerglobal32_0.swc`. It refuses an existing output file and
rejects output inside the source checkout. JDK 22.0.2 and the installed FFDec
produced 1,890 bytes with SHA-256
`0aef493f91b7ae766626c2151783cb5233e801f73bf5148614107e5320814c8e`.
Rebuilding reproduced this hash on October 25, 2026. Generated movies and Java
class files stay outside this package.

## Required runtime check

Use a new isolated profile with a stable movie URL; never point this fixture at
a game profile. Run it twice under the unpatched runtime to establish the failure.
Preserve that profile, copy it to a separate test profile, and read the copy with
the patched runtime. Require `PASS` for dictionary values and identity, vector
values and identity, and the within-root control, followed by
`AMF_REFS_READ_DONE`. Also run a fresh write/read cycle on the patched runtime.
Keep the runtime, fixture and profile identities with the results.

After that regression passes, test actual game checkpoint/relaunch behavior
using a disposable copy of the existing private game profile, including nonempty
progression collections. Do not normalize or rewrite the user's original save
as a substitute for repairing deserialization.

The installed WSL Rust 1.80.1 cannot build this edition-2024 workspace. A newer,
isolated toolchain and a pinned full Ruffle source checkout are still needed.
`git apply --check` and a successful fixture compilation establish source
applicability and fixture construction only, not runtime correctness.
