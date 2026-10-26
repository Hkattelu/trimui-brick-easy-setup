# Prepare the current game candidate

`Prepare-GameCandidate.ps1` builds the current private game movie from a locally
installed, purchased Windows copy of Deep Dungeons of Doom. It runs the existing
preparation helpers in order and checks the expected result after every step.
It does not install a runtime, contact the Brick or launch Steam.

Use Windows with PowerShell 7.2 or later. Keep the game's original installation
intact: the main SWF, `META-INF/AIR/application.xml` and the declared AIR extension
libraries are all required. The recognized main file has SHA-256
`595142a1136f286e1d76913722b46bf7dd207a5a326fe174170feab90325b4e0`.
Other revisions are refused.

Create a private parent directory, then choose a new output directory outside
both the game installation and this source package:

```powershell
./Prepare-GameCandidate.ps1 `
  -GameFile 'C:/Program Files (x86)/Steam/steamapps/common/deepdungeonsofdoom/ddd-0.1-SNAPSHOT.swf' `
  -OutputDirectory 'C:/private-tests/ddd-candidate'
```

The output directory must not already exist. The command rejects linked paths
and does not replace or delete existing files. If preparation fails after it
starts writing, retain that new folder for diagnosis and use a different output
directory for the next attempt.

The completed directory contains:

- `ddd.swf`: the final candidate, SHA-256
  `7406fc2cb24c5b2faf218797b1d6fcc6690fb8522c6f0bc7daf63853ad141d05`.
- `preparation.json`: input identities and the results of each preparation step.
- `SHA256SUMS`: checksums for the prepared files.
- `steps/`: intermediate movies and reports for comparison and recovery.

**Keep this whole output private.** It contains purchased game content, including
the original extension bytecode. Only the helper sources and documentation belong
in the shareable source package.

The candidate combines offline startup, button-menu adaptations, the startup-save
correction and the stash discard request. Silent logo timing remains enabled;
this does not repair audio. This movie completed the Sewer during human play;
the player reported lag and missing audio. Later menus and earned-item saves
remain unverified. Continue with the [private installation preparer](PRIVATE-INSTALL.md)
and its recorded pipeline-cache runtime to create an ordinary installation
candidate. Neither command produces a finished PortMaster package.
