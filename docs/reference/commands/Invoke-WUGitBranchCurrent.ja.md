---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Invoke-WUGitBranchCurrent
---

# Invoke-WUGitBranchCurrent

## SYNOPSIS

現在の Git のブランチ名を取得する。

## SYNTAX

### __AllParameterSets

```
Invoke-WUGitBranchCurrent [[-Path] <string>] [<CommonParameters>]
```

## DESCRIPTION

現在の Git のブランチ名を取得する。

## EXAMPLES

### 例 1

```powershell
Invoke-WUGitBranchCurrent
```

現在の Git のブランチ名を取得する。

## PARAMETERS

### -Path

作業ディレクトリを指定する。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
