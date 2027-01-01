---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Compare-WUPath
---

# Compare-WUPath

## SYNOPSIS

PATH 環境変数の二つの項目を比較する。

## SYNTAX

### __AllParameterSets

```
Compare-WUPath [-ReferencePath] <string> [-DifferencePath] <string> [[-Scope] <string>]
 [<CommonParameters>]
```

## DESCRIPTION

環境変数を展開し、Windows のパスの構文を正規化した後で、二つの PATH の項目を比較する。保存されている文字列は変更しない。

## EXAMPLES

### 例 1

```powershell
Compare-WUPath -ReferencePath 'C:\Tools' -DifferencePath 'c:\tools\'
```

正規化した値が同じなので、true を返す。

## PARAMETERS

### -DifferencePath

比較する二つ目のパスを指定する。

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

### -ReferencePath

比較する一つ目のパスを指定する。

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

### -Scope

パス内の参照を解決するときに使う環境変数のスコープを指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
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

### System.Boolean

## NOTES

## RELATED LINKS
