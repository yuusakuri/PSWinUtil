---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUVisualStudioCodeExtension
---

# Get-WUVisualStudioCodeExtension

## SYNOPSIS

インストールされている Visual Studio Code の拡張機能を一覧表示する。

## SYNTAX

### __AllParameterSets

```
Get-WUVisualStudioCodeExtension [-ShowVersion] [-Insiders] [<CommonParameters>]
```

## DESCRIPTION

インストールされている Visual Studio Code の拡張機能を一覧表示する。

## EXAMPLES

### 例 1

```powershell
Get-WUVisualStudioCodeExtension
```

インストールされている Visual Studio Code の拡張機能を一覧表示する。

## PARAMETERS

### -Insiders

Visual Studio Code Insiders を使う。

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -ShowVersion

インストールされている拡張機能のバージョンを含める。

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
