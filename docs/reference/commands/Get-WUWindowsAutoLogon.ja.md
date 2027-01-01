---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUWindowsAutoLogon
---

# Get-WUWindowsAutoLogon

## SYNOPSIS

Windows の自動ログオンの構成を読み取る。

## SYNTAX

### __AllParameterSets

```
Get-WUWindowsAutoLogon [<CommonParameters>]
```

## DESCRIPTION

Winlogon のレジストリキーから、有効かどうか、ユーザー名及び省略可能なドメインを取得する。パスワード及び LSA のプライベートデータは、読み取ることも返すこともない。

## EXAMPLES

### 例 1

```powershell
Get-WUWindowsAutoLogon
```

現在の Windows の自動ログオンの構成を取得する。

## PARAMETERS

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### PSWinUtil.WindowsAutoLogon

## NOTES

## RELATED LINKS
