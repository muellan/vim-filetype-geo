" Vim syntax file
" Language:    TRUMPF ToPs GEO geometry file
" Maintainer:  -
" Spec:        ToPs GEO interface, format version 2.4 (08.10.2012)
" Filenames:   *.geo, *.GEO
"
" Block structure (per the TRUMPF spec):
"   #~1, #~3, #~11, #~30, #~31, #~32, #~33, #~34, #~35, #~36, #~37, #~38,
"   #~331, #~332, #~371                                         (block starts)
"   #~END, #~EOF, #~KONT_END, #~BIEG_END, #~SUB_END,
"   #~TTINFO_END, #~ATTRIBUTE_END, #~BEND_ATTRIBUTE_END         (block ends)
"   #~TEXTINFO / ###~TEXTINFO                                   (copy info)
"   ##~~                                                        (section end)
"   |~                                                          (element end)

if exists('b:current_syntax')
  finish
endif

" GEO is line-oriented; case matters for the markers and element keywords.
syntax case match

" ---------------------------------------------------------------------------
" Block markers
" ---------------------------------------------------------------------------
" Start-of-block markers ( #~<digits> ). Anchored at the start of a line, with
" a strict end-of-line so we don't accidentally match #~END as a "#~" + "END"
" or grab tail text.
syntax match geoBlockStart  /^#\~\d\+\s*$/

" End-of-block / sentinel markers.
syntax match geoBlockEnd    /^#\~END\s*$/
syntax match geoBlockEnd    /^#\~EOF\s*$/
syntax match geoBlockEnd    /^#\~KONT_END\s*$/
syntax match geoBlockEnd    /^#\~BIEG_END\s*$/
syntax match geoBlockEnd    /^#\~SUB_END\s*$/
syntax match geoBlockEnd    /^#\~TTINFO_END\s*$/
syntax match geoBlockEnd    /^#\~ATTRIBUTE_END\s*$/
syntax match geoBlockEnd    /^#\~BEND_ATTRIBUTE_END\s*$/

" Per-copy textinfo wrapper inside #~34.
syntax match geoTextInfoOpen   /^#\~TEXTINFO\s*$/
syntax match geoTextInfoClose  /^###\~TEXTINFO\s*$/

" Section terminator and element/attribute terminator.
syntax match geoSectionEnd  /^##\~\~\s*$/
syntax match geoElementEnd  /^|\~\s*$/

" ---------------------------------------------------------------------------
" Element keywords (in #~32 / #~36 / #~38 blocks)
" ---------------------------------------------------------------------------
" These appear on their own line at the head of an element block.
"
" The single-letter `P` is the point-list marker inside #~31 and would be
" far too aggressive to match anywhere a capital P appears, so we anchor it
" to the whole line.
syntax match geoElementType /^P\s*$/
syntax match geoElementType /^\%(PKT\|LIN\|CIR\|ARC\|CLIN\|CCIR\|CHA\|FIL\|LED\|QUAD\|TXT\|ATT\|BATT\)\s*$/

" ---------------------------------------------------------------------------
" TEXTINFO key/value pairs (in #~30 and inside #~TEXTINFO ... ###~TEXTINFO)
" ---------------------------------------------------------------------------
" Pairs look like:  KEYWORD@value
" We highlight the key (everything up to '@' on a line starting with a known
" or well-formed identifier) and the '@' separator distinctly.

" The full list of documented keys from the spec.
syntax keyword geoInfoKey
      \ APPLICATION APPLICATIONVERS AUFTR BEARB BEZCH Coating COMPANY
      \ DREHINKR FNAME FoilType HINZUGELADEN IDENT MASCH MAT
      \ PART_EXTRA_INFO_1 PART_EXTRA_INFO_2 PART_EXTRA_INFO_3
      \ PART_EXTRA_INFO_4 PART_EXTRA_INFO_5 PART_EXTRA_INFO_6
      \ PART_EXTRA_INFO_7 PART_EXTRA_INFO_8 PART_EXTRA_INFO_9
      \ PART_EXTRA_INFO_10
      \ PART_FREEZE_POS PART_GROUP_INFO PART_NESTFITTYPE PART_NOT_ACTIVE
      \ PART_VERSION
      \ PIP_COLOR1 PIP_COLOR2 PIP_ELEMENT_STYLE1 PIP_ELEMENT_STYLE2
      \ PIP_HATCH_COLOR1 PIP_HATCH_COLOR2 PIP_PART_ID1 PIP_PART_ID2
      \ PIP_VISIBLE1 PIP_VISIBLE2
      \ PRIOFRGEO
      \ RECT_ASSISTANT_BEND_FACTOR RECT_ASSISTANT_REFERENCE_X
      \ RECT_ASSISTANT_REFERENCE_Y RECT_ASSISTANT_SIDE_DELTA
      \ RGLWK ROTALLOWED ScratchFreeNeeded SELECTED_BY_USER SKUND
      \ SMUSTERTEIL SOURCE_FILE_NAME TABS TEILANZAHL TEILANZAHLMAX
      \ TKUND TMUSTER TruMasName
      \ TUBE_LENGTH TUBE_PROFILE_CENTER TUBE_PROFILE_ID
      \ TUBE_PROFILE_START TUBE_PROFILE_TYPE
      \ WEIGHT WERKSTOFF XURABMESSG XUROFFSET YURABMESSG YUROFFSET

" Generic fallback: any UPPER_SNAKE identifier followed by '@' on its own
" line is treated as a key, so user-extended keywords still light up.
syntax match geoInfoKeyGeneric /^[A-Za-z][A-Za-z0-9_]*\ze@/

" The '@' separator itself.
syntax match geoInfoSep /@/

" ---------------------------------------------------------------------------
" Numbers
" ---------------------------------------------------------------------------
" Integers, signed floats, and scientific notation. We anchor the optional
" leading minus to "start of line or whitespace" so signed numbers like
" `-1` get captured whole. Order matters: when two `syn match` items match
" at the same start column, the one defined LAST wins (:h :syn-priority),
" so the float patterns come after the integer pattern.
syntax match geoNumber /\v(^|\s)@<=-?\d+>/
syntax match geoFloat  /\v(^|\s)@<=-?\d+\.\d*([eE][+-]?\d+)?>/
syntax match geoFloat  /\v(^|\s)@<=-?\.\d+([eE][+-]?\d+)?>/

" ---------------------------------------------------------------------------
" Highlight links
" ---------------------------------------------------------------------------
highlight default link geoBlockStart      PreProc
highlight default link geoBlockEnd        PreProc
highlight default link geoTextInfoOpen    PreProc
highlight default link geoTextInfoClose   PreProc
highlight default link geoSectionEnd      Special
highlight default link geoElementEnd      Special
highlight default link geoElementType     Type
highlight default link geoInfoKey         Identifier
highlight default link geoInfoKeyGeneric  Identifier
highlight default link geoInfoSep         Operator
highlight default link geoNumber          Number
highlight default link geoFloat           Float

let b:current_syntax = 'geo'
