# Fidus Writer design assets

Design assets for Fidus Writer 1.0 ("Design 5"), including the editable Penpot
source file, per-board exports and editor target mockups.

## Repository layout

- `penpot/1.0/` — the Penpot source file `1.0`, unpacked so its individual
  JSON, image and thumbnail files can be tracked and diffed with git
  (`manifest.json`, `files/`, `objects/`).
- `screens/` — exports of the 64 Penpot boards. Each board folder contains
  `screen.png`, `content.md` (visible text and element tree) and
  `structure.json`. See [`screens/README.md`](screens/README.md) and
  [`screens/index.json`](screens/index.json) for the board list.
- `editor/` — target mockup screenshots for the editor.
- `scripts/unzip-penpot.sh` — unpack a `.penpot` archive into a tracked
  directory.
- `scripts/rezip-penpot.sh` — package an unpacked directory back into a
  `.penpot` archive for importing into Penpot.
- `LICENSE` — GNU Lesser General Public License v3.0.

Packed `*.penpot` archives are ignored by git. The unpacked source under
`penpot/` is the source of truth.

## Editing the Penpot file

Requires `unzip` and `zip`.

1. Edit the files under `penpot/1.0/` (or extract a new export with the
   unzip script):

   ```bash
   # Replace the existing unpacked directory (after committing/backing up changes)
   rm -rf penpot/1.0
   scripts/unzip-penpot.sh 1.0.penpot penpot/1.0

   # Add a new version exported from Penpot
   scripts/unzip-penpot.sh ~/Downloads/1.1.penpot penpot/1.1
   ```

2. Package the modified directory into a `.penpot` archive that Penpot can
   import:

   ```bash
   # Defaults to penpot/1.0 -> 1.0.penpot
   scripts/rezip-penpot.sh

   # Or choose the source directory and output file explicitly
   scripts/rezip-penpot.sh penpot/1.1 1.1.penpot
   ```

3. In Penpot, create/open a project and choose **Import file** to load the
   generated `.penpot` archive.

Both scripts accept `--help` for a summary of their arguments.

## License

Copyright (C) 2026 Anne Wittorf Kojima

The design assets in this repository are free software: you can redistribute
them and/or modify them under the terms of the GNU Lesser General Public
License as published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version (LGPL-3.0-or-later).

See [`LICENSE`](LICENSE) for the full license text.
