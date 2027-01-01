---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Disable-WUClassicContextMenu
---

# Disable-WUClassicContextMenu

## SYNOPSIS

Windows 11 のエクスプローラーの従来のコンテキストメニューを無効にする。

## SYNTAX

### __AllParameterSets

```
Disable-WUClassicContextMenu [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

現在のユーザーのエクスプローラーのコンテキストメニューの互換性キーに作成した既定値を削除し、キーは残す。エクスプローラーは再起動しない。結果が表示されるには、エクスプローラーを再起動するか、又はユーザーがサインアウトする必要がある。現在のビルドでの動作は、サポートしている Windows 11 Home 及び Pro のビルドで引き続き検証が必要である。

## EXAMPLES

### 例 1

```powershell
Disable-WUClassicContextMenu
```

現在のユーザーのエクスプローラーのコンテキストメニューを標準の構成に戻す。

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
