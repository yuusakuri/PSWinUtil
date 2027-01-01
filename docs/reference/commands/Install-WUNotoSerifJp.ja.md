---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUNotoSerifJp
---

# Install-WUNotoSerifJp

## SYNOPSIS

現在のユーザーに Noto Serif JP の可変フォントをインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUNotoSerifJp [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

日本語のセリフ（明朝体）の書体である Noto Serif JP の TrueType フォントを Google Fonts からダウンロードし、SHA-256 ダイジェストを確認して、現在の Windows ユーザーにインストールする。フォントは現在のセッションに読み込むので、ほとんどのアプリはサインアウトせずにフォントを使える。フォントのディレクトリには管理者権限が不要である。

## EXAMPLES

### 例 1

```powershell
Install-WUNotoSerifJp
```

現在のユーザーに Noto Serif JP のフォントをインストールする。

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
