---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Join-WUUri
---

# Join-WUUri

## SYNOPSIS

基準の URI に対して相対 URI を解決する。

## SYNTAX

### __AllParameterSets

```
Join-WUUri [-BaseUri] <uri[]> [-RelativeUri] <string> [<CommonParameters>]
```

## DESCRIPTION

System.Uri の解決を使って、絶対 URI である基準の URI と相対 URI を結合する。スラッシュの扱い及び親のセグメントは、System.Uri の動作に従う。

## EXAMPLES

### 例 1

```powershell
Join-WUUri -BaseUri 'https://example.test/api/' -RelativeUri '../status'
```

https://example.test/status の System.Uri を返す。

### 例 2

```powershell
Join-WUUri -BaseUri '/api/' -RelativeUri 'status'
```

BaseUri が絶対 URI でないので、エラーを報告する。

## PARAMETERS

### -BaseUri

一つ以上の絶対 URI を基準の URI として指定する。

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

### -RelativeUri

各基準の URI に対して解決する相対 URI を指定する。

```yaml
Type: System.String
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

### System.Uri

## OUTPUTS

### System.Uri

## NOTES

## RELATED LINKS
