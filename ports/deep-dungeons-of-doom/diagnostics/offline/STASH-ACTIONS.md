# Stash action-menu candidate

October 26, 2026. Himan accepted combat, audio, quick quit, the skill tree,
Encyclopedia and Options, but found the stash confusing. The accepted menu movie
still used a different controller path from mouse input: Return transferred an
item immediately, while C opened an information panel without the native Move
and Discard buttons. Its selection overlay pulsed between 10% and 20% opacity.

A silent Brick run on a copy of the latest save confirmed that equipment could
move into the chest, a chest item could move into inventory, information opened,
and discard could be cancelled. Captures showed the missing action buttons.
The test exited through Start+Select in about 1.35 seconds. This was baseline
evidence, not a test of the new candidate.

## Proposed interaction

`Prepare-StashActions.ps1` makes Return and C open the original mouse action
panel for the selected item. It reuses the game's existing labels, artwork and
callbacks. Left/Up selects Move; Right/Down selects Discard; Return activates the
visible choice. Discard still opens the original confirmation. Space switches
inventory/chest when no panel is open, and Escape closes the current panel.

The item and action indicators use a steady 25% white overlay. The action panel
initially selects Move and consumes its initialization frame. Held Confirm does
not repeat. Nested confirmations and chest-full warnings keep ownership of input;
Back takes priority over a simultaneous action. No new help panel or game prose
is added.

Only `StashInventory.step` (4903), `StashChest.step` (4931), `ItemInfo.step`
(4909) and `ItemInfo.canStepParent` (4910) change. The native transfer, swap,
discard-confirmation, save and constructor routines remain byte-identical.
Combat, audio, global keyboard mapping and the skill tree are unchanged.

## Preparation and checked scope

Use PowerShell 7.2 or later and a new private output path:

```powershell
./Prepare-StashActions.ps1 -PrivateGameFile /private/ddd-altar.swf -OutputFile /private/ddd-stash.swf
```

| Identity | SHA-256 |
| --- | --- |
| Accepted menu input, 28,620,982 bytes | `0dbeb95bea2ad0d64cfb6617a79ff210c15a13183d17e05fc88bcde573fe0b91` |
| Stash candidate, 28,621,088 bytes | `df2b4af61a382e112eab5fd7e02db17f562325068621b6bb598fa0e9e9029804` |

The standalone preparer reproduces the privately assembled candidate exactly.
Whole-file reversal recovers the input. Parsed ABC comparison confirms that only
the four bodies and ItemInfo's local-register count differ; constants, assets
and other metadata are unchanged. Branch boundaries and stack/scope bounds pass.
Actual emitted instructions pass 135 focused scenarios covering empty slots,
panel creation, fresh/held Confirm, direction selection, Back priority, fading,
unexpected child structures and nested modal ownership. Display and native event
callbacks in this check are stand-ins, so it does not prove real transactions.

**This is prepared and mechanically checked, not installed or visually accepted.**
Himan unplugged the Brick for his own use. The new action panel still needs its
native rendered interaction and separate cleanup pass, including transfers both
ways, occupied-equipment swapping, discard cancel/confirm on a disposable save,
full-chest handling and save/reload. The final autonomous play pass remains open.

## Device handoff

The baseline test used a separate profile and preserved the canonical save.
Its quit was confirmed, but USB disconnected during the subsequent restoration
command; no restoration success marker was received. On reconnect, inspect actual
runtime, launcher and visible Tools-entry hashes before proceeding. Complete the
guarded restoration if necessary. Never promote the disposable profile to the
human profile. Private paths and current hashes are recorded outside this source
repository in `stash-final-20261026/DEVICE-HANDOFF.json`.
