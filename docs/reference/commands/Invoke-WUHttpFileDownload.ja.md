---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Invoke-WUHttpFileDownload
---

# Invoke-WUHttpFileDownload

## SYNOPSIS

自動的に再開しながら、HTTP でファイルをダウンロードする。

## SYNTAX

### __AllParameterSets

```
Invoke-WUHttpFileDownload [-Uri] <uri> [-Path] <string> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

HTTP 又は HTTPS の応答をファイルにダウンロードする。新しいダウンロードは、通常の GET 要求で開始する。データを書き込んだ後に要求又はストリームの転送が失敗した場合は、保存済みのファイルの長さから残りのバイトを要求する。サーバーが範囲要求を無視して 200 OK を返した場合は、ファイルを先頭から書き直す。追加のデータを書き込まずに失敗した場合は、操作を終了し、途中までのファイルを残す。

## EXAMPLES

### 例 1

```powershell
Invoke-WUHttpFileDownload -Uri 'https://example.com/package.zip' -Path 'C:\Downloads\package.zip'
```

package.zip をダウンロードし、進んだ後に転送が失敗した場合は、保存済みの内容から再開する。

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

保存先のファイルのパスを指定する。既存のファイルは途中までの内容として扱い、再開する位置に使う。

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

### -Uri

HTTP 又は HTTPS の絶対 URI を指定する。

```yaml
Type: System.Uri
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

### System.String

## NOTES

## RELATED LINKS
