---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Set-WUJapaneseImeHalfWidthInput
---

# Set-WUJapaneseImeHalfWidthInput

## SYNOPSIS

Microsoft IME のスペース、数字及び英字の入力を半角にする。

## SYNTAX

### __AllParameterSets

```
Set-WUJapaneseImeHalfWidthInput [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

現在のユーザーの Microsoft IME のスペース、数字及び英字の入力モードのレジストリ値を 0 に設定する。IME のプロセスは再起動しない。入力の動作、再読み込みの必要性及び永続性は、サポートしている Windows 11 Home 及び Pro のビルドで引き続き検証が必要である。

## EXAMPLES

### 例 1

```powershell
Set-WUJapaneseImeHalfWidthInput
```

Microsoft IME の三つの入力モードを半角入力に構成する。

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
