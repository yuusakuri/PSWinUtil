---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUCmdArgument
---

# ConvertTo-WUCmdArgument

## SYNOPSIS

Windows のバッチコマンドに渡す、サポートされている引数の値を引用符で囲む。

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUCmdArgument [-Argument] <string[]> [<CommonParameters>]
```

## DESCRIPTION

cmd.exe を通じて .cmd 又は .bat ファイルに渡す値を整形する。cmd.exe が展開する文字又は cmd.exe が確実に保持できない文字を含む値は拒否する。

## EXAMPLES

### 例 1

```powershell
'install', 'C:\Program Files\App' | ConvertTo-WUCmdArgument
```

サポートされている各値を、それぞれ別のバッチコマンドの引数として引用符で囲む。

## PARAMETERS

### -Argument

一つ以上のバッチコマンドの引数の値を指定する。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
