set background=dark
if exists('g:colors_name')
hi clear
if exists('syntax_on')
syntax reset
endif
endif
let g:colors_name = 'lushwal'
highlight Normal guifg=#8BC36F guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight! link MiniTablineFill Normal
highlight Added guifg=#44772C guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniDepsChangeAdded Added
highlight! link MiniDiffSignAdd Added
highlight BackBlue guifg=#4A5568 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BackCyan guifg=#1F2822 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BackGreen guifg=#2A2239 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BackMagenta guifg=#5D4B5D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BackRed guifg=#2A261E guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BackYellow guifg=#352636 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Black guifg=#061811 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Blue guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BlueBack guifg=#90A8B2 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BlueHarsh guifg=#4A5568 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Bold guifg=#8BC36F guibg=#13131B guisp=NONE blend=NONE gui=bold
highlight Boolean guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BrightBlack guifg=#44772C guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BrightBlue guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BrightCyan guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BrightGreen guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BrightGrey guifg=#689D58 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BrightMagenta guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BrightRed guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BrightWhite guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight BrightYellow guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Changed guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniDiffSignChange Changed
highlight Character guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight ColorColumn guifg=NONE guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight Comment guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight! link MiniDepsPlaceholder Comment
highlight! link MiniJump2dDim Comment
highlight ComplMatchIns guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Conceal guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight! link Whitespace Conceal
highlight Conditional guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Constant guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniIconsPurple Constant
highlight Cursor guifg=#13131B guibg=#8BC36F guisp=NONE blend=NONE gui=NONE
highlight CursorColumn guifg=NONE guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight CursorLine guifg=NONE guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight! link MiniPickPreviewLine CursorLine
highlight CursorLineFold guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight CursorLineNr guifg=#74AB59 guibg=#13131B guisp=NONE blend=NONE gui=bold
highlight! link MiniStatuscolumnSepCursor CursorLineNr
highlight CursorLineSign guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight Cyan guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight CyanBack guifg=#294422 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight CyanHarsh guifg=#1F2822 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Debug guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Define guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Delimiter guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniMapSymbolView Delimiter
highlight DiagnosticDeprecated guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=strikethrough
highlight! link MiniCompletionDeprecated DiagnosticDeprecated
highlight DiagnosticError guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniIconsRed DiagnosticError
highlight DiagnosticFloatingError guifg=#E2C8C5 guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight! link MiniClueNextKeyWithPostkeys DiagnosticFloatingError
highlight DiagnosticFloatingHint guifg=#893454 guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight! link MiniInputHint DiagnosticFloatingHint
highlight DiagnosticFloatingInfo guifg=#6E5D07 guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight! link MiniClueSeparator DiagnosticFloatingInfo
highlight! link MiniPickHeader DiagnosticFloatingInfo
highlight DiagnosticFloatingOk guifg=#44772C guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight! link MiniInputAdded DiagnosticFloatingOk
highlight DiagnosticFloatingWarn guifg=#DDE9E9 guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight! link MiniClueDescGroup DiagnosticFloatingWarn
highlight! link MiniCompletionInfoBorderOutdated DiagnosticFloatingWarn
highlight! link MiniFilesBorderModified DiagnosticFloatingWarn
highlight! link MiniInputHide DiagnosticFloatingWarn
highlight! link MiniInputSpecial DiagnosticFloatingWarn
highlight! link MiniPickBorderBusy DiagnosticFloatingWarn
highlight DiagnosticHint guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniDepsHint DiagnosticHint
highlight! link MiniIconsCyan DiagnosticHint
highlight DiagnosticInfo guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniDepsInfo DiagnosticInfo
highlight! link MiniIconsBlue DiagnosticInfo
highlight DiagnosticOk guifg=#44772C guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniIconsGreen DiagnosticOk
highlight DiagnosticSignError guifg=#E2C8C5 guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight DiagnosticSignHint guifg=#893454 guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight! link MiniCmdlinePeekSign DiagnosticSignHint
highlight DiagnosticSignInfo guifg=#6E5D07 guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight DiagnosticSignOk guifg=#44772C guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight DiagnosticSignWarn guifg=#DDE9E9 guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight! link MiniCmdlinePeekLineNr DiagnosticSignWarn
highlight DiagnosticUnderlineError guifg=#E2C8C5 guibg=NONE guisp=#E2C8C5 blend=NONE gui=undercurl
highlight DiagnosticUnderlineHint guifg=#893454 guibg=NONE guisp=#893454 blend=NONE gui=undercurl
highlight DiagnosticUnderlineInfo guifg=#6E5D07 guibg=NONE guisp=#6E5D07 blend=NONE gui=undercurl
highlight DiagnosticUnderlineOk guifg=#44772C guibg=NONE guisp=#44772C blend=NONE gui=undercurl
highlight DiagnosticUnderlineWarn guifg=#DDE9E9 guibg=NONE guisp=#DDE9E9 blend=NONE gui=undercurl
highlight DiagnosticUnnecessary guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight DiagnosticVirtualTextError guifg=#E2C8C5 guibg=#5D4B5D guisp=NONE blend=NONE gui=NONE
highlight DiagnosticVirtualTextHint guifg=#893454 guibg=#352636 guisp=NONE blend=NONE gui=NONE
highlight DiagnosticVirtualTextInfo guifg=#6E5D07 guibg=#2A2239 guisp=NONE blend=NONE gui=NONE
highlight DiagnosticVirtualTextOk guifg=#44772C guibg=#2A261E guisp=NONE blend=NONE gui=NONE
highlight DiagnosticVirtualTextWarn guifg=#DDE9E9 guibg=#4A5568 guisp=NONE blend=NONE gui=NONE
highlight DiagnosticWarn guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniDepsMsgBreaking DiagnosticWarn
highlight! link MiniIconsOrange DiagnosticWarn
highlight! link MiniIconsYellow DiagnosticWarn
highlight DiffAdd guifg=#44772C guibg=#2A261E guisp=NONE blend=NONE gui=bold
highlight! link DiffAdded DiffAdd
highlight! link MiniDepsTitleUpdate DiffAdd
highlight! link MiniDiffOverAdd DiffAdd
highlight! link diffAdded DiffAdd
highlight DiffChange guifg=#6E5D07 guibg=#2A2239 guisp=NONE blend=NONE gui=NONE
highlight! link MiniDiffOverContext DiffChange
highlight! link diffChanged DiffChange
highlight DiffDelete guifg=#E2C8C5 guibg=#5D4B5D guisp=NONE blend=NONE gui=bold
highlight! link DiffRemoved DiffDelete
highlight! link MiniDepsTitleError DiffDelete
highlight! link MiniDiffOverDelete DiffDelete
highlight! link diffRemoved DiffDelete
highlight DiffFile guifg=#6E5D07 guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight DiffLine guifg=#893454 guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight DiffNewFile guifg=#44772C guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight DiffText guifg=#8BC36F guibg=#6E5D07 guisp=NONE blend=NONE gui=NONE
highlight! link MiniDepsTitleSame DiffText
highlight! link MiniDiffOverChange DiffText
highlight! link MiniDiffOverChangeBuf DiffText
highlight Directory guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniFilesDirectory Directory
highlight! link MiniPickIconDirectory Directory
highlight EndOfBuffer guifg=#1D1E26 guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight Error guifg=#E2C8C5 guibg=#5D4B5D guisp=NONE blend=NONE gui=NONE
highlight ErrorMsg guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight Exception guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Float guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight FloatBorder guifg=#4C674D guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight! link LspInfoBorder FloatBorder
highlight! link MiniClueBorder FloatBorder
highlight! link MiniCmdlinePeekBorder FloatBorder
highlight! link MiniFilesBorder FloatBorder
highlight! link MiniInputBorder FloatBorder
highlight! link MiniNotifyBorder FloatBorder
highlight! link MiniPickBorder FloatBorder
highlight FloatFooter guifg=#4C674D guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight FloatTitle guifg=#74AB59 guibg=#181821 guisp=NONE blend=NONE gui=bold
highlight! link MiniClueTitle FloatTitle
highlight! link MiniCmdlinePeekTitle FloatTitle
highlight! link MiniFilesTitle FloatTitle
highlight! link MiniFilesTitleFocused FloatTitle
highlight! link MiniNotifyTitle FloatTitle
highlight! link MiniPickBorderText FloatTitle
highlight FoldColumn guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight Folded guifg=#893454 guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight Function guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniIconsAzure Function
highlight Green guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight GreenBack guifg=#492F60 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight GreenHarsh guifg=#2A2239 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Grey guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Identifier guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight IncSearch guifg=#13131B guibg=#DDE9E9 guisp=NONE blend=NONE gui=NONE
highlight! link CurSearch IncSearch
highlight! link MiniOperatorsExchangeFrom IncSearch
highlight! link MiniPickPreviewRegion IncSearch
highlight Include guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Italic guifg=#8BC36F guibg=#13131B guisp=NONE blend=NONE gui=italic
highlight Keyword guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Label guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LineNr guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight! link IblScope LineNr
highlight! link MiniStatuscolumnSep LineNr
highlight LineNrAbove guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight LineNrBelow guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight LogLvInfo guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LogLvPass guifg=#44772C guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LogLvSuccess guifg=#44772C guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LspInlayHint guifg=#4C674D guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight LspReferenceRead guifg=NONE guibg=#1D1E26 guisp=NONE blend=NONE gui=NONE
highlight LspReferenceText guifg=NONE guibg=#1D1E26 guisp=NONE blend=NONE gui=NONE
highlight LspReferenceWrite guifg=NONE guibg=#1D1E26 guisp=#DDE9E9 blend=NONE gui=underline
highlight LspSignatureActiveParameter guifg=#B0CCA3 guibg=#2A2239 guisp=NONE blend=NONE gui=bold
highlight! link MiniCompletionActiveParameter LspSignatureActiveParameter
highlight LushwalAttentionComment guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalAttentionContext guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalAttentionData guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalAttentionFunc guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalAttentionKeyword guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalAttentionObject guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalAttentionPunctuation guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor0 guifg=#061811 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor0d guifg=#0B1915 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor0p guifg=#44772C guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor0t guifg=#101819 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor1 guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor1d guifg=#463D16 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor1p guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor1t guifg=#2A261E guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor2 guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor2d guifg=#492F60 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor2p guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor2t guifg=#2A2239 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor3 guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor3d guifg=#5D324A guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor3p guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor3t guifg=#352636 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor4 guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor4d guifg=#90A8B2 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor4p guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor4t guifg=#4A5568 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor5 guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor5d guifg=#AB8287 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor5p guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor5t guifg=#5D4B5D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor6 guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor6d guifg=#294422 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor6p guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor6t guifg=#1F2822 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor7 guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor7d guifg=#526F4D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor7p guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight LushwalColor7t guifg=#363F3F guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Macro guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Magenta guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MagentaBack guifg=#AB8287 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MagentaHarsh guifg=#5D4B5D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MatchParen guifg=#74AB59 guibg=#2A2239 guisp=NONE blend=NONE gui=bold
highlight MiniAnimateCursor guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=reverse,nocombine
highlight MiniClueNextKey guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniCursorword guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=underline
highlight! link MiniCursorwordCurrent MiniCursorword
highlight MiniDiffOverContextBuf guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniFilesCursorLine guifg=NONE guibg=#2A2239 guisp=NONE blend=NONE gui=NONE
highlight MiniFilesFile guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniHipatternsFixme guifg=#E2C8C5 guibg=#5D4B5D guisp=NONE blend=NONE gui=bold
highlight MiniHipatternsHack guifg=#DDE9E9 guibg=#4A5568 guisp=NONE blend=NONE gui=bold
highlight MiniHipatternsNote guifg=#6E5D07 guibg=#2A2239 guisp=NONE blend=NONE gui=bold
highlight MiniHipatternsTodo guifg=#B0CCA3 guibg=#1F2822 guisp=NONE blend=NONE gui=bold
highlight MiniIconsGrey guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniIndentscopePrefix guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=nocombine
highlight MiniIndentscopeSymbol guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight MiniIndentscopeSymbolOff guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight MiniInputCaret guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniInputPrompt guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniJump guifg=#B0CCA3 guibg=NONE guisp=#B0CCA3 blend=NONE gui=underline
highlight MiniJump2dSpot guifg=NONE guibg=NONE guisp=#B0CCA3 blend=NONE gui=undercurl
highlight MiniJump2dSpotAhead guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=bold
highlight MiniJump2dSpotUnique guifg=NONE guibg=NONE guisp=#B0CCA3 blend=NONE gui=undercurl
highlight MiniPickCursor guifg=NONE guibg=NONE guisp=NONE blend=100 gui=nocombine
highlight MiniPickMatchCurrent guifg=#13131B guibg=#B0CCA3 guisp=NONE blend=NONE gui=NONE
highlight MiniPickMatchRanges guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniPickPrompt guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniPickPromptCaret guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniPickPromptPrefix guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniSnippetsCurrent guifg=NONE guibg=NONE guisp=#DDE9E9 blend=NONE gui=underdouble
highlight MiniSnippetsCurrentReplace guifg=NONE guibg=NONE guisp=#E2C8C5 blend=NONE gui=underdouble
highlight MiniSnippetsFinal guifg=NONE guibg=NONE guisp=#44772C blend=NONE gui=underdouble
highlight MiniSnippetsUnvisited guifg=NONE guibg=NONE guisp=#893454 blend=NONE gui=underdouble
highlight MiniSnippetsVisited guifg=NONE guibg=NONE guisp=#6E5D07 blend=NONE gui=underdouble
highlight MiniStarterCurrent guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight MiniStarterFooter guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=italic
highlight MiniStarterHeader guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight MiniStarterInactive guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=italic
highlight MiniStarterItem guifg=#8BC36F guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight MiniStarterItemBullet guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniStarterItemPrefix guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight MiniStarterQuery guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight MiniStarterSection guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MiniStatuscolumnDim guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight MiniStatuscolumnDimCursor guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight MiniStatuslineDevinfo guifg=#8BC36F guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight MiniStatuslineFileinfo guifg=#6E5D07 guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight MiniStatuslineFilename guifg=#74AB59 guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight MiniStatuslineInactive guifg=#4C674D guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight MiniStatuslineModeCommand guifg=#13131B guibg=#DDE9E9 guisp=NONE blend=NONE gui=bold
highlight MiniStatuslineModeInsert guifg=#13131B guibg=#74AB59 guisp=NONE blend=NONE gui=bold
highlight MiniStatuslineModeNormal guifg=#13131B guibg=#B0CCA3 guisp=NONE blend=NONE gui=bold
highlight MiniStatuslineModeOther guifg=#8BC36F guibg=#693588 guisp=NONE blend=NONE gui=bold
highlight MiniStatuslineModeReplace guifg=#8BC36F guibg=#893454 guisp=NONE blend=NONE gui=bold
highlight MiniStatuslineModeVisual guifg=#13131B guibg=#E2C8C5 guisp=NONE blend=NONE gui=bold
highlight MiniSurround guifg=#13131B guibg=#DDE9E9 guisp=NONE blend=NONE gui=NONE
highlight MiniTablineCurrent guifg=#74AB59 guibg=#2A2239 guisp=NONE blend=NONE gui=bold
highlight MiniTablineHidden guifg=#4C674D guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight MiniTablineModifiedCurrent guifg=#DDE9E9 guibg=#2A2239 guisp=NONE blend=NONE gui=bold
highlight MiniTablineModifiedHidden guifg=#893454 guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight MiniTablineModifiedVisible guifg=#DDE9E9 guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight MiniTablineTrunc guifg=#4C674D guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight MiniTablineVisible guifg=#8BC36F guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight MiniTestEmphasis guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=bold
highlight MiniTestFail guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight MiniTestPass guifg=#44772C guibg=NONE guisp=NONE blend=NONE gui=bold
highlight MiniTrailspace guifg=#E2C8C5 guibg=#5D4B5D guisp=NONE blend=NONE gui=NONE
highlight ModeMsg guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight MoreMsg guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight MsgArea guifg=#8BC36F guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight MsgSeparator guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight NonText guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight NormalFloat guifg=#8BC36F guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight! link MiniAnimateNormalFloat NormalFloat
highlight! link MiniClueDescSingle NormalFloat
highlight! link MiniCmdlinePeekNormal NormalFloat
highlight! link MiniFilesNormal NormalFloat
highlight! link MiniInputNormal NormalFloat
highlight! link MiniMapNormal NormalFloat
highlight! link MiniNotifyLspProgress NormalFloat
highlight! link MiniNotifyNormal NormalFloat
highlight! link MiniPickIconFile NormalFloat
highlight! link MiniPickNormal NormalFloat
highlight Number guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Operator guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight PMenu guifg=#8BC36F guibg=#1D1E26 guisp=NONE blend=NONE gui=NONE
highlight PMenuSel guifg=#13131B guibg=#B0CCA3 guisp=NONE blend=NONE gui=NONE
highlight! link WildMenu PMenuSel
highlight PmenuExtra guifg=#4C674D guibg=#1D1E26 guisp=NONE blend=NONE gui=NONE
highlight PmenuExtraSel guifg=#13131B guibg=#B0CCA3 guisp=NONE blend=NONE gui=NONE
highlight PmenuKind guifg=#32641B guibg=#1D1E26 guisp=NONE blend=NONE gui=NONE
highlight PmenuKindSel guifg=#13131B guibg=#B0CCA3 guisp=NONE blend=NONE gui=NONE
highlight PmenuMatch guifg=#DDE9E9 guibg=#1D1E26 guisp=NONE blend=NONE gui=NONE
highlight PmenuMatchSel guifg=#13131B guibg=#B0CCA3 guisp=NONE blend=NONE gui=bold
highlight PmenuSbar guifg=NONE guibg=#1D1E26 guisp=NONE blend=NONE gui=NONE
highlight PmenuThumb guifg=NONE guibg=#4C674D guisp=NONE blend=NONE gui=NONE
highlight PreProc guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Question guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight QuickFixLine guifg=NONE guibg=#352636 guisp=NONE blend=NONE gui=bold
highlight RainbowDelimiterBlue guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight RainbowDelimiterCyan guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight RainbowDelimiterGreen guifg=#44772C guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight RainbowDelimiterOrange guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight RainbowDelimiterRed guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight RainbowDelimiterViolet guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight RainbowDelimiterYellow guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Red guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight RedBack guifg=#463D16 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight RedHarsh guifg=#2A261E guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Removed guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniDepsChangeRemoved Removed
highlight! link MiniDiffSignDelete Removed
highlight Repeat guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Search guifg=#13131B guibg=#DDE9E9 guisp=NONE blend=NONE gui=NONE
highlight! link MdRenderHighlight Search
highlight! link MiniTablineTabpagesection Search
highlight SignColumn guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight! link MiniCmdlinePeekSep SignColumn
highlight Special guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link MiniMapSymbolCount Special
highlight SpecialChar guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight SpecialComment guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=bold,italic
highlight SpellBad guifg=#E2C8C5 guibg=NONE guisp=#E2C8C5 blend=NONE gui=undercurl
highlight SpellCap guifg=#DDE9E9 guibg=NONE guisp=#DDE9E9 blend=NONE gui=undercurl
highlight SpellLocal guifg=#6E5D07 guibg=NONE guisp=#6E5D07 blend=NONE gui=undercurl
highlight SpellRare guifg=#893454 guibg=NONE guisp=#893454 blend=NONE gui=undercurl
highlight Statement guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight StatusLine guifg=#8BC36F guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight StatusLineNC guifg=#4C674D guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight StatusLineTerm guifg=#74AB59 guibg=#181821 guisp=NONE blend=NONE gui=NONE
highlight StatusLineTermNC guifg=#4C674D guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight StorageClass guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight String guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Structure guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Substitute guifg=#13131B guibg=#E2C8C5 guisp=NONE blend=NONE gui=NONE
highlight Subtle1 guifg=#13131B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Subtle10 guifg=#1D1E26 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Subtle2 guifg=#15151E guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Subtle3 guifg=#15151E guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Subtle5 guifg=#181821 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight SubtleBlue guifg=#90A8B2 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight SubtleCyan guifg=#294422 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight SubtleGreen guifg=#492F60 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight SubtleMagenta guifg=#AB8287 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight SubtleRed guifg=#463D16 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight SubtleYellow guifg=#5D324A guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight TabLine guifg=#4C674D guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight TabLineFill guifg=#4C674D guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight TabLineSel guifg=#74AB59 guibg=#2A2239 guisp=NONE blend=NONE gui=bold
highlight Tag guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Terminal guifg=#8BC36F guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight Title guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight! link MiniDepsTitle Title
highlight! link MiniMapSymbolLine Title
highlight Todo guifg=#B0CCA3 guibg=#13131B guisp=NONE blend=NONE gui=bold
highlight Type guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Typedef guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Underlined guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=underline
highlight VertSplit guifg=#4C674D guibg=#13131B guisp=NONE blend=NONE gui=NONE
highlight! link WinSeparator VertSplit
highlight VirtColumn guifg=#15151E guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight Visual guifg=NONE guibg=#352636 guisp=NONE blend=NONE gui=NONE
highlight! link MiniPickMatchMarked Visual
highlight VisualNOS guifg=NONE guibg=#352636 guisp=NONE blend=NONE gui=NONE
highlight WarningMsg guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight White guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight! link IblIndent Whitespace
highlight! link IblWhitespace Whitespace
highlight WinBar guifg=#74AB59 guibg=#181821 guisp=NONE blend=NONE gui=bold
highlight WinBarNC guifg=#4C674D guibg=#15151E guisp=NONE blend=NONE gui=NONE
highlight Yellow guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight YellowBack guifg=#5D324A guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight YellowHarsh guifg=#352636 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight gitCommitOverflow guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight gitCommitSummary guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @attribute guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @attribute.builtin guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @boolean guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @character guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @character.special guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @class guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @class.builtin guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @comment guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @comment.documentation guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @comment.error guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @comment.note guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @comment.todo guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=bold,italic
highlight @comment.warning guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @conditional guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @constant guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @constant.builtin guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @constant.macro guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @constructor guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @debug guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @define guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @diff.delta guifg=#6E5D07 guibg=#2A2239 guisp=NONE blend=NONE gui=NONE
highlight @diff.minus guifg=#E2C8C5 guibg=#5D4B5D guisp=NONE blend=NONE gui=NONE
highlight @diff.plus guifg=#44772C guibg=#2A261E guisp=NONE blend=NONE gui=NONE
highlight @enum guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @enumMember guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @error guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @exception guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @field guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @function guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @function.builtin guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @function.call guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @function.macro guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @function.method guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @function.method.call guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @include guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @interface guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.conditional guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.conditional.ternary guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.coroutine guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.debug guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.directive guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.directive.define guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.exception guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.export guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.function guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.import guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.modifier guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.operator guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.repeat guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.return guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @keyword.type guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @label guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.mod.deprecated guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=strikethrough
highlight @lsp.mod.readonly guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.class guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.decorator guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.enum guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.enumMember guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.function guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.interface guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.macro guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.method guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.module guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.namespace guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.operator guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.parameter guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.property guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.struct guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.type guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.typeParameter guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.type.variable guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.class.declaration guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.function.call guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.function.declaration guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.method.call guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.method.declaration guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.parameter.declaration guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.property.declaration guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.selfParameter.declaration guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.struct.declaration guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.type.declaration guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.variable.declaration guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @lsp.typemod.variable.readonly guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.diff.add guifg=#44772C guibg=#2A261E guisp=NONE blend=NONE gui=bold
highlight @markup.diff.delete guifg=#E2C8C5 guibg=#5D4B5D guisp=NONE blend=NONE gui=bold
highlight @markup.emphasis guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @markup.environment guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.environment.name guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.heading guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @markup.heading.1 guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @markup.heading.2 guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @markup.heading.3 guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @markup.heading.4 guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @markup.heading.5 guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @markup.heading.6 guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @markup.italic guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @markup.link guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=underline
highlight @markup.link.label guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.link.url guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=underline
highlight @markup.list guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.list.checked guifg=#44772C guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.list.unchecked guifg=#4C674D guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.math guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.note guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.quote guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @markup.raw guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.raw.block guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.reference guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @markup.strikethrough guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=strikethrough
highlight @markup.strong guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @markup.todo guifg=#B0CCA3 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @markup.underline guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=underline
highlight @method guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @method.call guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @module guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @module.builtin guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @namespace guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @neorg.definitions.content.norg guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @neorg.definitions.title.norg guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @neorg.headings.1.title.norg guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @neorg.headings.2.title.norg guifg=#32641B guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @neorg.headings.3.title.norg guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @neorg.headings.4.title.norg guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @neorg.headings.5.title.norg guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @neorg.headings.6.title.norg guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @neorg.markup.verbatim.norg guifg=#693588 guibg=#1D1E26 guisp=NONE blend=NONE gui=NONE
highlight @neorg.quotes.1.content.norg guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @neorg.quotes.2.content.norg guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @neorg.quotes.3.content.norg guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @neorg.quotes.4.content.norg guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @neorg.quotes.5.content.norg guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @neorg.quotes.6.content.norg guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @none guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @number guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @number.float guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @operator guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @parameter guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @preproc guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @property guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @punctuation.bracket guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @punctuation.delimiter guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @punctuation.special guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @repeat guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @storageclass guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @string guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @string.documentation guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @string.escape guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @string.regex guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @string.regexp guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @string.special guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @string.special.path guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @string.special.symbol guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @string.special.url guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=underline
highlight @struct guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @symbol guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @tag guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @tag.attribute guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @tag.builtin guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @tag.delimiter guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @text guifg=#8BC36F guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @text.bold guifg=#8BC36F guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @text.danger guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @text.diff.add guifg=#44772C guibg=#2A261E guisp=NONE blend=NONE gui=bold
highlight @text.diff.delete guifg=#E2C8C5 guibg=#5D4B5D guisp=NONE blend=NONE gui=bold
highlight @text.emphasis guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @text.environment guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @text.environment.name guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @text.italic guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=italic
highlight @text.literal guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @text.math guifg=#693588 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @text.note guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @text.reference guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @text.strike guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=strikethrough
highlight @text.strong guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @text.title guifg=#74AB59 guibg=NONE guisp=NONE blend=NONE gui=bold
highlight @text.todo guifg=#B0CCA3 guibg=#13131B guisp=NONE blend=NONE gui=bold
highlight @text.underline guifg=NONE guibg=NONE guisp=NONE blend=NONE gui=underline
highlight @text.uri guifg=#6E5D07 guibg=NONE guisp=NONE blend=NONE gui=underline
highlight @type guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @type.builtin guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @type.definition guifg=#DDE9E9 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @type.qualifier guifg=#893454 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @variable guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @variable.builtin guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @variable.member guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @variable.parameter guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
highlight @variable.parameter.builtin guifg=#E2C8C5 guibg=NONE guisp=NONE blend=NONE gui=NONE
