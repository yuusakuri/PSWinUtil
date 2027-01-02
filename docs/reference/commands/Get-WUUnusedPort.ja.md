---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUUnusedPort
---

# Get-WUUnusedPort

## SYNOPSIS

ローカルで利用可能なTCPポートを取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUUnusedPort [[-AddressFamily] <string>] [<CommonParameters>]
```

## DESCRIPTION

ローカルで利用可能なTCPポートを取得する。

## EXAMPLES

### 例1

```powershell
Get-WUUnusedPort
```

ローカルで利用可能なTCPポートを取得する。

## PARAMETERS

### -AddressFamily

アドレスファミリーとしてIPv4又はIPv6を選択する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

## OUTPUTS

### System.Int32

## NOTES

## RELATED LINKS
