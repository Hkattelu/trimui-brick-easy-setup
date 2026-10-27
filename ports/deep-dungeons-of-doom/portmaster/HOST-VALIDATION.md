# Local packaging checks — October 27, 2026

This records desktop preparation and archive checks. The Brick was with the
player throughout this work. No device connection, installation, game run or
save replacement was attempted. The new PortMaster entry is not hardware tested.

## Artifacts

| Local artifact | Bytes | SHA256 |
| --- | ---: | --- |
| Player preview, `deepdungeonsofdoom.zip` | 23,140,394 | `30ed89125471d0e7b014d597c91551ab63220cd158c8ed916d090d0c16738d36` |
| Corresponding source materials, `ddd-source-materials.zip` | 169,686,574 | `dfe59911a02b5e13bb2c9d763c0b7d6e44849c3a4dda1aaf7a15a37555127acf` |

The preview has 1,442 files, including a nested 22-file preparation/source ZIP.
It excludes purchased game movies, AIR extensions, Steam libraries, saves,
backups and private session logs. Its screenshot is an unedited native gameplay
capture. The source bundle contains 78 files: the complete accepted Ruffle patch,
eight exact source crates, all 16 native source packages and original helper
sources. These archives remain local and unpublished.

## What passed

- The private-install helper assembled the accepted runtime and verified all
  461 input manifest entries. Wrong runtime/helper/provenance and malformed
  dependency inputs were refused. No original input was changed.
- The portable entry passed fake-platform checks for discovery, relocation,
  NX script rewriting, integrity failures, process exit propagation and the
  PortMaster message-close exit hook. Core process-ownership and quit checks
  passed separately. No graphical or audio process was started.
- Both save-bank formats passed import tests: byte-identical profile copying,
  retained verified backups, and refusal of existing progress, incomplete or
  corrupt saves, nested paths and concurrent import locks. These used inactive
  PC snapshots. They do not verify tonight's newer progress or native reload.
- The actual preview archive passed safe extraction, content hashes, executable
  modes, installed metadata/image paths, missing-game refusal, the real shell
  integrity check and deliberate runtime corruption. Overlaying an update
  preserved private game, profile and backup sentinels.
- PortMaster's upstream `load_port`, `parse_gameinfo` and `build_port_zip`
  functions accepted the catalogue. All 1,442 resulting file contents matched
  the local builder. There were no catalogue errors. Three generic warnings
  identify the intentionally retained internal shell helpers; only the top-level
  script is the menu entry. This is not catalogue acceptance or a reserved name.
- The final preview differs from that checked archive only in launcher help
  messages and their content hashes. All final archive hashes were checked and
  the launcher fixture rerun. Metadata, artwork, runtime and preparation sources
  are unchanged. Sources extracted from the final ZIP completed all 16
  preparation stages, reproducing `df2b4af6...` with original inputs unchanged.
- All 49 supplemental notice downloads matched pinned hashes. Collection
  produced 969 notice files for a conservative closure of 527 Rust and 20 native
  packages. All source archive entries passed hash verification. The complete
  70-file Ruffle patch passed a reverse application check against the clean
  accepted source index. No fresh runtime build was performed.

The upstream packaging tools were retrieved from
[PortMaster-New](https://github.com/PortsMaster/PortMaster-New/tree/main/tools).
Their inspected contents were hashed in the local audit:

| Tool | SHA256 |
| --- | --- |
| `build_release.py` | `deeff293ade237588506e9646653e46e229e068dba4f395163748de320624253` |
| `build_gameinfo.py` | `6c6ca53858dd9cff46d4206a3380731e15260bd7501b1aacd2b31c87f8f93e77` |
| `libs/util.py` | `86f9e923e66bf42a3093e26de3350cc1ff822f0cfaed8a4b3f0a3984348893ff` |

## Still required

1. When the player has finished, export and back up the latest complete inactive
   profile. Never replace it with an older desktop snapshot. Install separately,
   import into an empty profile and check ordinary launch, progress, audio and
   quick quit through the normal Ports entry. Retain the original playtest.
2. Resolve standard WestonPack compatibility. The preview accepts the tested
   NX 0.2.8 Preview 1 archive; the catalogue currently supplies different bytes
   labelled 0.2.7.1 and lacks NX's EGL compatibility library. It remains untested.
3. Complete redistribution review, including the RealFFT notice gap and source
   availability/replacement requirements. Arrange publication of corresponding
   sources with any eventual binary release. The builders do not grant rights.
4. Obtain any remaining player feedback on the stash revision and prepare a
   reviewable PortMaster submission. No push, upload or submission has occurred.

Raw evidence stays in the private `ddd-port-work/portmaster-package-20261027`
workspace. It includes older snapshots and prepared proprietary game content;
that whole directory must never be uploaded as the release.
