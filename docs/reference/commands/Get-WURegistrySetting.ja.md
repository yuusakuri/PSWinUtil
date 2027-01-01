---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WURegistrySetting
---

# Get-WURegistrySetting

## SYNOPSIS

Windowsのレジストリ設定の状態を取得する。

## SYNTAX

### __AllParameterSets

```
Get-WURegistrySetting [-Name] <string[]> [-Scope <string[]>] [<CommonParameters>]
```

## DESCRIPTION

一つ以上のスコープで、名前付きのレジストリ設定の状態を取得する。Autoでは、Machineの対象より先にUserの対象を選択する。結果は、オプション名、NotConfigured又はMixedである。

## EXAMPLES

### 例1

```powershell
Get-WURegistrySetting -Name 'DarkMode' -Scope User
```

現在のユーザーのDarkModeの設定の現在の状態を取得する。

### 例2

```powershell
Get-WURegistrySetting -Name 'DarkMode' -Scope User, Machine
```

User及びMachineのスコープで、DarkModeの設定の現在の状態を取得する。

## PARAMETERS

### -Name

配布している設定データにある一つ以上のレジストリ設定の名前を指定する。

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

### -Scope

Auto、User及びMachineのうち一つ以上を指定する。Autoは、ほかのスコープと組み合わせられない。既定値はAutoである。

```yaml
Type: System.String[]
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

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
