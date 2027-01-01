---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUNativeCommandArgument
---

# ConvertTo-WUNativeCommandArgument

## SYNOPSIS

ネイティブコマンドの引数の値を変換する。

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUNativeCommandArgument [-Argument] <string[]> [<CommonParameters>]
```

## DESCRIPTION

Windows PowerShell では、空のネイティブコマンドの引数を保持するために、明示的な一対の引用符を返す。その他の値及びその他の PowerShell のエディションでは、値を変更せずに返す。

## EXAMPLES

### 例 1

```powershell
ConvertTo-WUNativeCommandArgument -Argument ''
```

空の値を保持する引数の表現を返す。

### 例 2

```powershell
'first', '', 'third' | ConvertTo-WUNativeCommandArgument
```

パイプラインから受け取った各引数の値を変換する。

## PARAMETERS

### -Argument

変換する一つ以上のネイティブコマンドの引数の値を指定する。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
