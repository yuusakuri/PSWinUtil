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

Windows のスタートアップの項目を取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUStartupEntry [[-Name] <string>] [[-Scope] <string[]>] [<CommonParameters>]
```

## DESCRIPTION

現在のユーザー及びローカルマシンの一つ以上の Run レジストリキーから、スタートアップのコマンドラインを取得する。コマンドラインは、保存されているとおりに返し、解析しない。

## EXAMPLES

### 例 1

```powershell
Get-WUStartupEntry -Name 'ExampleApp' -Scope User
```

ExampleApp という名前の、現在のユーザーのスタートアップの項目を取得する。

### 例 2

```powershell
Get-WUStartupEntry -Name 'ExampleApp' -Scope User, Machine
```

現在のユーザー及びローカルマシンのスタートアップの項目から ExampleApp を取得する。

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

All、User 及び Machine のうち一つ以上を指定する。All は User 及び Machine を選択する。既定値は All である。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### PSWinUtil.StartupEntry

## NOTES

## RELATED LINKS
