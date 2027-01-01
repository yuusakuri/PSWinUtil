---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Remove-WUPathEnvironmentVariable
---

# Remove-WUPathEnvironmentVariable

## SYNOPSIS

Process、User 又は Machine の PATH の値から、選択した項目を削除する。

## SYNTAX

### __AllParameterSets

```
Remove-WUPathEnvironmentVariable [-Path] <string[]> [-Scope <string[]>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

一つ以上の Process、User 又は Machine の PATH の値から、一致するパスを削除する。照合には Compare-WUPath を使い、選択したスコープで参照を展開し、空白を取り除き、区切り文字及び完全に解決した絶対パスを正規化し、ルートは保持し、大文字と小文字の違い及びルート以外の末尾の区切り文字を無視する。一致しない既存の項目の文字列及び順序は変えない。

## EXAMPLES

### 例 1

```powershell
Remove-WUPathEnvironmentVariable -Path 'C:\Tools\' -Scope User
```

保存されているパスの末尾にバックスラッシュがない場合でも、現在のユーザーの PATH から C:\Tools を削除する。

### 例 2

```powershell
Remove-WUPathEnvironmentVariable -Path 'C:\Tools' -Scope Process, User
```

現在のプロセス及び現在のユーザーの PATH の値から C:\Tools を削除する。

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

### -Path

削除する一つ以上のパスを指定する。パスは存在しなくてもよい。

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

### -Scope

Process、User 及び Machine のうち一つ以上を指定する。既定値は Process である。

```yaml
Type: System.String[]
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

### System.String

## OUTPUTS

### None

## NOTES

## RELATED LINKS
