---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Assert-WUCommand
---

# Assert-WUCommand

## SYNOPSIS

指定した名前のコマンドが PATH にない場合に例外をスローする。

## SYNTAX

### __AllParameterSets

```
Assert-WUCommand [-Name] <string[]> [<CommonParameters>]
```

## DESCRIPTION

指定したコマンド名をどれも PowerShell が解決できない場合に、エラーをスローする。

## EXAMPLES

### 例 1

```powershell
Assert-WUCommand -Name 'git'
```

git が PATH にない場合に例外をスローする。

## PARAMETERS

### -Name

探す一つ以上のコマンド名を指定する。

```yaml
Type: System.String[]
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

## NOTES

## RELATED LINKS
