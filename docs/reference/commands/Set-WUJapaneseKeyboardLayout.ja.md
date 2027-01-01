---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Set-WUJapaneseKeyboardLayout
---

# Set-WUJapaneseKeyboardLayout

## SYNOPSIS

日本語の Microsoft IME で使う物理的なキーボードの配列を設定する。

## SYNTAX

### __AllParameterSets

```
Set-WUJapaneseKeyboardLayout [-Layout] <string> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

現在のユーザーの言語リストを日本語に置き換え、日本語のプリロードの項目を構成し、US 又は日本語の物理的なキーボードに合わせて、日本語のキーボードレイアウト及びキーボードドライバーのレジストリ値を設定する。このコマンドは Windows を再起動しない。再起動が必要である。物理的なキーの動作、Microsoft IME での入力及び元に戻す操作は、サポートしている Windows 11 Home 及び Pro のデバイスで引き続き検証が必要である。

## EXAMPLES

### 例 1

```powershell
Set-WUJapaneseKeyboardLayout -Layout US
```

US の物理的なキーボード用に、日本語の Microsoft IME を構成する。

### 例 2

```powershell
Set-WUJapaneseKeyboardLayout -Layout Japanese
```

日本語の物理的なキーボード用に、日本語の Microsoft IME を構成する。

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

### -Layout

US 又は Japanese を指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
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

### PSWinUtil.JapaneseKeyboardLayout

## NOTES

## RELATED LINKS
