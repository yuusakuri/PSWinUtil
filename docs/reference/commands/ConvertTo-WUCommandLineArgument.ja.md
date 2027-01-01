---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUCommandLineArgument
---

# ConvertTo-WUCommandLineArgument

## SYNOPSIS

Windows の実行可能ファイルのコマンドラインに渡す引数を引用符で囲む。

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUCommandLineArgument [-Argument] <string> [-AlwaysQuote] [<CommonParameters>]
```

## DESCRIPTION

Windows の標準の引数解析規則に従う実行可能ファイルのために、一つの引数を整形する。引用符の前及び引用符で囲んだ引数の末尾にある円記号はエスケープする。

## EXAMPLES

### 例 1

```powershell
ConvertTo-WUCommandLineArgument -Argument 'C:\Program Files\Example\app.exe' -AlwaysQuote
```

引用符で囲んだ実行可能ファイルのパスを返す。

## PARAMETERS

### -AlwaysQuote

引用符で囲む必要がない場合でも、引数を引用符で囲む。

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

### -Argument

引数の文字列を指定する。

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

### None

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
