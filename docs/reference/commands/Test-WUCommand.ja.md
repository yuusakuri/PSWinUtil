---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUCommand
---

# Test-WUCommand

## SYNOPSIS

コマンドが利用可能かをテストする。

## SYNTAX

### __AllParameterSets

```
Test-WUCommand [-Name] <string[]> [<CommonParameters>]
```

## DESCRIPTION

指定した各コマンドの名前を PowerShell が解決できるかを返す。

## EXAMPLES

### 例 1

```powershell
Test-WUCommand -Name 'git'
```

PATH で git が利用できる場合に True を返す。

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

### System.Boolean

## NOTES

## RELATED LINKS
