# Source and license review

This local preview is not a distribution approval. It contains no purchased
SWFs, AIR extensions, Steam libraries, user saves or private session logs.
The game must be prepared from each player's own purchased copy.

The accepted Ruffle binary was built from local source checkpoint
`d3978ccb84e10dabbbd8710caf74f0946eb56671`, based on upstream
`159d7dbbca40bd475c8693df011b3dbf66213844`. Its root license permits MIT or
Apache-2.0. Rust dependencies have their own notices; their conservative normal
and build dependency inventory includes build tools and may overinclude features
resolved elsewhere in the workspace. It is not a binary reachability analysis.

The native libraries come from the exact Ubuntu arm64 packages recorded in
`portable/packages.json`. Their original copyright files are retained below
`portable/usr/share/doc/`. Complete standard license texts and copies of package
notices are collected in `licenses/`. Some libraries have LGPL source obligations;
the notices alone do not satisfy every condition for distributing a binary.
Keep exact corresponding source archives, packaging patches and build information
available with any eventual release. Review relinking/replacement support before
publication; the integrity manifest must not be presented as a legal restriction
on modifying open-source components.

`licenses/inventory.json` records collected texts and any missing notices. The
builder deliberately reports `redistributionReviewComplete: false`; it cannot
grant rights or replace a review of the actual release. Fonts and bundled native
code within Rust crates also need their own notices. WestonPack is supplied
separately by PortMaster and is not included in this archive.

Original project sources are in the public source checkout under
`ports/deep-dungeons-of-doom`; local checkpoints have not necessarily been pushed.
The package includes the required original preparation and migration sources in
`setup/ddd-preparation-tools.zip`. The local source-materials bundle contains the
complete accepted runtime diff, its locked MPL/font crate sources, helper sources
and all 16 exact Ubuntu source packages. See `RUNTIME-SOURCE.md` for reconstruction
instructions and validation limits. No private game movie is part of that source
bundle. It remains unpublished alongside the player preview.

RealFFT 3.5.0 omitted its standalone MIT notice. The supplement now pins the
[notice added upstream](https://github.com/HEnquist/realfft/commit/9fdcf59c60c7ecacbf75774d378a068811a2e6ea)
for 3.5.1. Comparing that commit with the 3.5.0 tag changes only the version,
changelog and license file; the implementation is unchanged. The exact 3.5.0
crate remains in the source bundle. This resolves the missing-notice item;
it does not close the remaining source, library replacement or hardware checks.
