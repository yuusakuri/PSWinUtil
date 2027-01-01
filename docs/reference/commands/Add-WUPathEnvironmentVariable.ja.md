---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Add-WUPathEnvironmentVariable
---

# Add-WUPathEnvironmentVariable

## SYNOPSIS

PATH 環境変数にパスを追加する。

## SYNTAX

### __AllParameterSets

```
Add-WUPathEnvironmentVariable [-Path] <string[]> [-Scope <string[]>] [-Prepend] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

Process、User 又は Machine の一つ以上の PATH の値にパスを追加する。値を読み取るときに、空の PATH の項目は削除する。既存の項目の文字列及び順序は保持する。重複の確認には Compare-WUPath を使い、選択したスコープで参照を展開し、空白を取り除き、区切り文字及び完全に解決した絶対パスを正規化し、ルートを保持し、大文字と小文字の違い及びルート以外の末尾の区切り文字を無視する。

## EXAMPLES

### 例 1

```powershell
Add-WUPathEnvironmentVariable -Path 'C:\Tools', 'C:\Apps\bin' -Scope User
```

現在のユーザーの PATH の末尾に二つのパスを追加する。

### 例 2

```powershell
Add-WUPathEnvironmentVariable -Path 'C:\Required\bin' -Scope Process -Prepend
```

現在のプロセスの PATH の先頭にパスを追加する。

### 例 3

```powershell
Add-WUPathEnvironmentVariable -Path 'C:\Tools' -Scope Process, User
```

現在のプロセス及び現在のユーザーの PATH の値に C:\Tools を追加する。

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

追加する一つ以上のパスを指定する。パスは存在しなくてもよい。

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

### -Prepend

新しいパスを既存の PATH の項目の前に追加する。既定では、新しいパスを既存の項目の後に追加する。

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
