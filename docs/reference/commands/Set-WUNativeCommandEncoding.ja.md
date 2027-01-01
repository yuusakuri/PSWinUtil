---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Set-WUNativeCommandEncoding
---

# Set-WUNativeCommandEncoding

## SYNOPSIS

ネイティブコマンドの入出力のエンコーディングを UTF-8 に設定する。

## SYNTAX

### __AllParameterSets

```
Set-WUNativeCommandEncoding [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

現在の PowerShell のプロセスのコンソールの入力エンコーディング、コンソールの出力エンコーディング及びネイティブのパイプラインの出力エンコーディングを、バイトオーダーマークなしの UTF-8 に設定する。ファイルを扱うコマンドのエンコーディングの既定値は変更しない。

## EXAMPLES

### 例 1

```powershell
Set-WUNativeCommandEncoding
```

現在の PowerShell のプロセスで、ネイティブコマンドとやり取りする標準入力及び標準出力に UTF-8 を使う。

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

### None

## OUTPUTS

### None

## NOTES

## RELATED LINKS
