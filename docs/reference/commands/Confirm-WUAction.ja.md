---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Confirm-WUAction
---

# Confirm-WUAction

## SYNOPSIS

はい又はいいえの回答を求め、回答がはいかどうかを返す。

## SYNTAX

### __AllParameterSets

```
Confirm-WUAction [[-Message] <string>] [[-Caption] <string>] [[-Default] <string>]
 [<CommonParameters>]
```

## DESCRIPTION

ホストの選択プロンプトを表示する。これは-Confirmと同じプロンプトである。コンソールには"[Y] Yes  [N] No  [?] Help (default is "N")"を表示し、大文字又は小文字のY又はNを受け付け、それ以外の回答ではもう一度尋ね、Enterキーを押すと既定の回答を選択する。既定はいいえなので、誤ってEnterキーを押しても操作は承認されない。

-NonInteractiveで開始したセッションなど、ユーザーに尋ねられないセッションでは、プロンプトは失敗する。システムを変更するコマンドでは、ユーザーに-Confirm及び-WhatIfを提供するSupportsShouldProcessを優先する。

## EXAMPLES

### 例1

```powershell
if (Confirm-WUAction -Message 'Remove the cache?') { Remove-Item -LiteralPath $cache -Recurse }
```

ユーザーがYと回答した場合にだけ、キャッシュを削除する。

### 例2

```powershell
Confirm-WUAction -Message 'Open the log?' -Default Yes
```

ユーザーがYと回答するか、又はEnterキーを押した場合に$trueを返す。

## PARAMETERS

### -Caption

質問の上に表示するタイトルを指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Default

Enterキーを押したときに選択する回答として、Yes又はNoを指定する。既定値はNoである。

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

### -Message

質問を指定する。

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

### CommonParameters

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### None

## OUTPUTS

### System.Boolean

## NOTES

## RELATED LINKS
