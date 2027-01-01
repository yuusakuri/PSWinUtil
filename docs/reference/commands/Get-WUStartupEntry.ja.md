---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUStartupEntry
---

# Get-WUStartupEntry

## SYNOPSIS

Windowsのスタートアップの項目を取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUStartupEntry [[-Name] <string>] [[-Scope] <string[]>] [<CommonParameters>]
```

## DESCRIPTION

現在のユーザー及びローカルマシンの一つ以上のRunレジストリキーから、スタートアップのコマンドラインを取得する。コマンドラインは、保存されているとおりに返す。

## EXAMPLES

### 例1

```powershell
Get-WUStartupEntry -Name 'ExampleApp' -Scope User
```

ExampleAppという名前の、現在のユーザーのスタートアップの項目を取得する。

### 例2

```powershell
Get-WUStartupEntry -Name 'ExampleApp' -Scope User, Machine
```

現在のユーザー及びローカルマシンのスタートアップの項目からExampleAppを取得する。

## PARAMETERS

### -Name

スタートアップの項目の名前を指定する。省略した場合は、選択したスコープの名前付きの項目を全て返す。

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

### -Scope

All、User及びMachineのうち一つ以上を指定する。AllはUser及びMachineを選択する。既定値はAllである。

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

### CommonParameters

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### None

## OUTPUTS

### PSWinUtil.StartupEntry

## NOTES

## RELATED LINKS
