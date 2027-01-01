---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUPublicIPAddress
---

# Get-WUPublicIPAddress

## SYNOPSIS

選択したインターネット上のエンドポイントから見たパブリックIPアドレスを取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUPublicIPAddress [[-AddressFamily] <string>] [<CommonParameters>]
```

## DESCRIPTION

選択したインターネット上のエンドポイントから見たパブリックIPアドレスを取得する。

## EXAMPLES

### 例1

```powershell
Get-WUPublicIPAddress
```

選択したインターネット上のエンドポイントから見たパブリックIPアドレスを取得する。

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

### System.Net.IPAddress

## NOTES

## RELATED LINKS
