---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Select-WUBoundParameter
---

# Select-WUBoundParameter

## SYNOPSIS

バインドされたパラメーターの辞書から、名前を指定した項目を選択する。

## SYNTAX

### __AllParameterSets

```
Select-WUBoundParameter [-BoundParameters] <IDictionary> [-Name] <string[]> [<CommonParameters>]
```

## DESCRIPTION

指定した辞書に存在する、要求した名前だけを含むハッシュテーブルを作成する。値は、false 又は null の場合でもそのまま保つ。

## EXAMPLES

### 例 1

```powershell
$parameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
```

バインドされた WhatIf 及び Confirm のパラメーターを含むハッシュテーブルを作成する。

## PARAMETERS

### -BoundParameters

項目を選択する、バインドされたパラメーターの辞書を指定する。

```yaml
Type: System.Collections.IDictionary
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

### -Name

選択するパラメーターの名前を指定する。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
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

### None

## OUTPUTS

### System.Collections.Hashtable

## NOTES

## RELATED LINKS
