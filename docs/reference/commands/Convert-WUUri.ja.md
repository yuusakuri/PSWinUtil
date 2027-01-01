---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Convert-WUUri
---

# Convert-WUUri

## SYNOPSIS

選択した構成要素を取り除いて URI を変換する。

## SYNTAX

### __AllParameterSets

```
Convert-WUUri [-Uri] <uri[]> [-WithoutQuery] [-WithoutFragment] [<CommonParameters>]
```

## DESCRIPTION

System.UriBuilder を使って、選択したクエリ又はフラグメントを含まない新しい URI を作成する。入力した URI は変更しない。

## EXAMPLES

### 例 1

```powershell
Convert-WUUri -Uri 'https://example.test/items?q=one#top' -WithoutQuery
```

クエリを取り除き、フラグメントを残した URI を返す。

### 例 2

```powershell
Convert-WUUri -Uri 'https://example.test/items'
```

変換が一つも選択されていないので、エラーを報告する。

## PARAMETERS

### -Uri

変換する一つ以上の絶対 URI を指定する。

```yaml
Type: System.Uri[]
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

### -WithoutFragment

フラグメントを取り除く。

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

### -WithoutQuery

クエリを取り除く。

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

### System.Uri

## OUTPUTS

### System.Uri

## NOTES

## RELATED LINKS
