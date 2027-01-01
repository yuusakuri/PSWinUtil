---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUEnvironmentVariable
---

# Get-WUEnvironmentVariable

## SYNOPSIS

Process、User 又は Machine のスコープから環境変数の値を読み取る。

## SYNTAX

### __AllParameterSets

```
Get-WUEnvironmentVariable [-Name] <string[]> [-Scope <string[]>] [-NoExpand] [<CommonParameters>]
```

## DESCRIPTION

Process、User 又は Machine の一つ以上のスコープから環境変数の値を取得する。永続的な展開可能な値は、選択したスコープの Windows の環境ブロックを使って展開する。存在しない変数については何も出力しない。

## EXAMPLES

### 例 1

```powershell
Get-WUEnvironmentVariable -Name 'JAVA_HOME' -Scope User
```

現在のユーザーの環境から JAVA_HOME を取得する。

### 例 2

```powershell
Get-WUEnvironmentVariable -Name 'JAVA_HOME' -Scope Process, User
```

現在のプロセス及び現在のユーザーの環境から、指定した順序で JAVA_HOME を取得する。

## PARAMETERS

### -Name

一つ以上の環境変数の名前を指定する。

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

### -NoExpand

永続的な User 又は Machine の値を、環境変数の参照を展開せずに返す。Process の値は変わらない。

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

### -Scope

Process、User 及び Machine のうち一つ以上を指定する。既定値は Process である。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
