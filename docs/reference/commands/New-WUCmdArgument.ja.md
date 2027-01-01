---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WUCmdArgument
---

# New-WUCmdArgument

## SYNOPSIS

Windows のバッチコマンド用の cmd.exe の引数文字列を作成する。

## SYNTAX

### __AllParameterSets

```
New-WUCmdArgument [-CommandPath] <string> [[-ArgumentList] <string[]>] [<CommonParameters>]
```

## DESCRIPTION

サポートしている引数の値で .cmd 又は .bat ファイルを実行するための、完全な cmd.exe の引数文字列を作成する。結果は ProcessStartInfo.Arguments に使う。

## EXAMPLES

### 例 1

```powershell
New-WUCmdArgument -CommandPath 'C:\Program Files\Tool\tool.cmd' -ArgumentList @('install', 'C:\Program Files\App')
```

ツール及びその二つの値のための cmd.exe の引数を作成する。

## PARAMETERS

### -ArgumentList

バッチコマンドに渡す値を指定する。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CommandPath

バッチコマンドのパスを指定する。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
