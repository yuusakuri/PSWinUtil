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

Windowsのバッチコマンドに渡す、サポートされている引数の値を引用符で囲む。

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUCmdArgument [-Argument] <string[]> [<CommonParameters>]
```

## DESCRIPTION

cmd.exeを通じて.cmd又は.batファイルに渡す値を整形する。cmd.exeが展開する文字又はcmd.exeが確実に保持できない文字を含む値は拒否する。

## EXAMPLES

### 例1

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

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
