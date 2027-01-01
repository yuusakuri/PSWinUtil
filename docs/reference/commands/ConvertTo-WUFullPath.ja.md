---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUFullPath
---

# ConvertTo-WUFullPath

## SYNOPSIS

ファイルシステムのパスを完全修飾パスに変換する。

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUFullPath [-Path] <string[]> [<CommonParameters>]
```

## DESCRIPTION

相対パス又は完全修飾パスのファイルシステムのパスを、存在するかどうかを確認せずに変換する。その他の PowerShell プロバイダーのパスは拒否する。

## EXAMPLES

### 例 1

```powershell
ConvertTo-WUFullPath -Path '.\logs\app.log'
```

ファイルが存在しなくても、ファイルシステムの完全修飾パスを返す。

### 例 2

```powershell
ConvertTo-WUFullPath -Path 'Env:\Path'
```

Environment プロバイダーはファイルシステムのプロバイダーではないので、エラーを報告する。

## PARAMETERS

### -Path

変換する一つ以上のファイルシステムのパスを指定する。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- FullName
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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
