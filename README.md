# vim-filetype-geo — Syntax highlighting for TRUMPF ToPs GEO files

VIM syntax highlighting, filetype detection, and optional folding for the
TRUMPF ToPs GEO geometry file format (`*.geo`) format version 2.4.


## Features

- **Filetype detection.** The `.geo` extension is shared with other tools
  (Gmsh, for example), so detection sniffs the first few lines for a TRUMPF
  block marker (`#~1` or `#~EOF`) before claiming the file. Non-TRUMPF `.geo`
  files are left alone.
- **Syntax highlighting** for:
  - Block start markers (`#~1`, `#~3`, `#~30`, `#~33`, `#~37`, `#~331`, …)
  - Block end markers (`#~END`, `#~EOF`, `#~KONT_END`, `#~BIEG_END`,
    `#~SUB_END`, `#~TTINFO_END`, `#~ATTRIBUTE_END`, `#~BEND_ATTRIBUTE_END`)
  - The per-copy textinfo wrapper `#~TEXTINFO` … `###~TEXTINFO`
  - Section terminator `##~~` and element terminator `|~`
  - Element type keywords: `P`, `PKT`, `LIN`, `CIR`, `ARC`, `CLIN`, `CCIR`,
    `CHA`, `FIL`, `LED`, `QUAD`, `TXT`, `ATT`, `BATT`
  - All documented TEXTINFO keywords (`BEZCH`, `WERKSTOFF`, `MAT`, `BEARB`,
    `AUFTR`, `ROTALLOWED`, the `PART_EXTRA_INFO_*` family, `TUBE_*`,
    `PIP_*`, etc.), plus a generic fallback so user-extended keywords still
    light up.
  - Numeric literals — signed integers, signed floats, and scientific
    notation.
- **Optional folding** keyed off block markers — see *Configuration* below.


## Configuration

```vim
" Enable block folding for GEO files. Off by default.
let g:geo_fold = 1

" Force the 'geo' filetype on every .geo file without sniffing.
" Useful if you only ever open TRUMPF files. Off by default.
let g:geo_force_filetype = 1
```


## Highlight Groups

The syntax file uses the following groups, all linked to standard groups
via `highlight default link` so they pick up your colorscheme automatically.
Override any of them in your `vimrc` if you want to tune the look:

| Group                | Default link | What it matches                                    |
| -------------------- | ------------ | -------------------------------------------------- |
| `geoBlockStart`      | `PreProc`    | `#~<digits>`                                       |
| `geoBlockEnd`        | `PreProc`    | `#~END`, `#~EOF`, `#~KONT_END`, …                  |
| `geoTextInfoOpen`    | `PreProc`    | `#~TEXTINFO`                                       |
| `geoTextInfoClose`   | `PreProc`    | `###~TEXTINFO`                                     |
| `geoSectionEnd`      | `Special`    | `##~~`                                             |
| `geoElementEnd`      | `Special`    | `\|~`                                              |
| `geoElementType`     | `Type`       | `P`, `PKT`, `LIN`, `CIR`, `ARC`, …                 |
| `geoInfoKey`         | `Identifier` | Documented TEXTINFO keys (e.g. `BEZCH`)            |
| `geoInfoKeyGeneric`  | `Identifier` | Any `^IDENT@` not in the documented list           |
| `geoInfoSep`         | `Operator`   | The `@` separator in TEXTINFO pairs                |
| `geoNumber`          | `Number`     | Integer literals (signed)                          |
| `geoFloat`           | `Float`      | Float and scientific-notation literals (signed)    |

Example override:

```vim
highlight geoElementType ctermfg=cyan guifg=#56b6c2 cterm=bold gui=bold
highlight geoInfoKey     ctermfg=green
```

## Folding

When `g:geo_fold` is set, the buffer uses `foldmethod=expr` with a small
expression that opens a fold on every `#~<digits>` block marker and on
`#~TEXTINFO`, and closes one on every end marker (`#~END`, `#~EOF`,
`#~KONT_END`, `#~BIEG_END`, `#~SUB_END`, `#~TTINFO_END`,
`#~ATTRIBUTE_END`, `#~BEND_ATTRIBUTE_END`, `###~TEXTINFO`). Folds are flat
(single-level) by design — the format's nesting is mild and a flat view
keeps `zM` / `zR` predictable.


## Note

A small sample file is bundled in `samples/sample.geo`.

Disclaimer: this plugin is largely vibe-coded, but seems to work fine.

