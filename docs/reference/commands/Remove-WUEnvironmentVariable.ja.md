---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Remove-WUEnvironmentVariable
---

# Remove-WUEnvironmentVariable

## SYNOPSIS

選択した Process、User 又は Machine のスコープから環境変数を削除する。

## SYNTAX

### __AllParameterSets

```
Remove-WUEnvironmentVariable [-Name] <string[]> [-Scope <string[]>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

Process、User 又は Machine のスコープから一つ以上の環境変数を削除する。存在しない変数は無視する。永続的な User 又は Machine の値が変わった場合は、全ての名前を処理した後に、Windows の環境の変更の通知を一度送る。選択した名前及びスコープごとに、WhatIf 及び Confirm をサポートする。

## EXAMPLES

### 例 1

```powershell
Remove-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Scope User
```

現在のユーザーの環境から MY_TOOL_HOME を削除する。

### 例 2

```powershell
Remove-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Scope Process, User
```

現在のプロセス及び現在のユーザーの環境から MY_TOOL_HOME を削除する。

## PARAMETERS

### -Confirm

コマンドレットを実行する前に確認を求める。

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -WhatIf

コマンドレットを実行した場合の動作を表示する。コマンドレットは実行しない。

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

### None

## NOTES

## RELATED LINKS
