---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUChromeProfileEmail
---

# Get-WUChromeProfileEmail

## SYNOPSIS

Chrome のプロファイルに記録されているメールアドレスを取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUChromeProfileEmail [-ProfilePath] <string> [<CommonParameters>]
```

## DESCRIPTION

Chrome のプロファイルに記録されているメールアドレスを取得する。

## EXAMPLES

### 例 1

```powershell
Get-WUChromeProfileEmail -ProfilePath 'C:\Chrome\Default'
```

Chrome のプロファイルに記録されているメールアドレスを取得する。

## PARAMETERS

### -ProfilePath

Chrome のプロファイルディレクトリを指定する。

```yaml
Type: System.String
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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
