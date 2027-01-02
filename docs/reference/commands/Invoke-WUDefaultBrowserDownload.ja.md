---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Invoke-WUDefaultBrowserDownload
---

# Invoke-WUDefaultBrowserDownload

## SYNOPSIS

既定のブラウザーでファイルをダウンロードする。

## SYNTAX

### __AllParameterSets

```
Invoke-WUDefaultBrowserDownload [-Uri] <uri> [-FileName <string>] [-DownloadDirectory <string>]
 [-TimeoutSeconds <int>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

HTTP又はHTTPSのURIをWindowsの既定のブラウザーで開き、既存のダウンロードディレクトリで、ダウンロード途中のファイルがなくなり、正確に対象のファイルが現れるまで待つ。このコマンドは、PowerShellから直接HTTP通信ができない環境での使用を想定している。

## EXAMPLES

### 例1

```powershell
Invoke-WUDefaultBrowserDownload -Uri 'https://example.com/package.zip'
```

URIを開き、現在のユーザーのDownloadsディレクトリにpackage.zipが現れるまで待つ。

### 例2

```powershell
Invoke-WUDefaultBrowserDownload -Uri 'https://example.com/current' -FileName 'package.zip' -DownloadDirectory 'C:\Downloads' -Force
```

C:\Downloads\package.zipを、ブラウザーでのダウンロードが完了したファイルで置き換える。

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

### -DownloadDirectory

既存のブラウザーのダウンロードディレクトリを指定する。既定値は、現在のユーザーのDownloadsディレクトリである。

```yaml
Type: System.String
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

### -FileName

対象のファイルの名前を、パスの末尾の要素として指定する。省略した場合は、URIのパスの最後のセグメントを使う。

```yaml
Type: System.String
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

### -Force

ブラウザーを起動する前に、既存の対象ファイルを削除することを許可する。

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

### -TimeoutSeconds

ファイルサイズの増加が観測されない状態で、タイムアウトするまでの最大の秒数を指定する。ダウンロード途中のファイル又は対象のファイルが大きくなると、カウンターは元に戻る。既定値は240である。

```yaml
Type: System.Int32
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

### -Uri

HTTP又はHTTPSのダウンロード用の絶対URIを指定する。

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

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### None

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
