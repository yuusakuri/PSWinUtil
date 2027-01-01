---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUWaifu2xExtensionGui
---

# Install-WUWaifu2xExtensionGui

## SYNOPSIS

Waifu2x-Extension-GUI のポータブル版の最新の安定版リリースをインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUWaifu2xExtensionGui [[-Destination] <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

GitHub 上の発行元から Windows x64 用の完全版のリリースをダウンロードし、SHA-256 ダイジェストを検証して、バージョンごとのフォルダーに展開する。そのリリースの既存のインストールがある場合は、それを再利用する。その他のリリース及びその設定は、それぞれのフォルダーに残る。

## EXAMPLES

### 例 1

```powershell
Install-WUWaifu2xExtensionGui
```

最新の安定版リリースをインストールし、実行可能ファイルのパスを返す。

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

### -Destination

バージョンごとのインストールを格納する親ディレクトリを指定する。既定値は、現在のユーザーのローカルの Programs ディレクトリの下にある Waifu2x-Extension-GUI フォルダーである。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

### System.String

## NOTES

## RELATED LINKS
