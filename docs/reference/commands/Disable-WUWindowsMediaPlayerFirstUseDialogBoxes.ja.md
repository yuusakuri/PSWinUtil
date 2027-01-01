---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Disable-WUWindowsMediaPlayerFirstUseDialogBoxes
---

# Disable-WUWindowsMediaPlayerFirstUseDialogBoxes

## SYNOPSIS

Windows Media Player の初回使用時のダイアログボックスを無効にする。

## SYNTAX

### __AllParameterSets

```
Disable-WUWindowsMediaPlayerFirstUseDialogBoxes [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Windows Media Player の初回使用時のダイアログボックスに Disable オプションを適用する。レジストリの変更は、レジストリのプロパティを扱うコマンドが行う。

## EXAMPLES

### 例 1

```powershell
Disable-WUWindowsMediaPlayerFirstUseDialogBoxes
```

Windows Media Player の初回使用時のダイアログボックスを無効にする。

## PARAMETERS

### -Confirm

コマンドレットを実行する前に確認を求める。

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WhatIf

コマンドレットを実行した場合の動作を表示する。コマンドレットは実行しない。

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### None

## NOTES

## RELATED LINKS
