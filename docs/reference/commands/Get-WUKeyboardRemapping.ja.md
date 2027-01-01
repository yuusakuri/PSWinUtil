---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUKeyboardRemapping
---

# Get-WUKeyboardRemapping

## SYNOPSIS

構成されている Windows のキーボードのスキャンコードの割り当てを読み取る。

## SYNTAX

### __AllParameterSets

```
Get-WUKeyboardRemapping [<CommonParameters>]
```

## DESCRIPTION

マシンの Scancode Map のレジストリ値を読み取って検証し、各割り当てを返す。レジストリの変更がキーボードの入力に反映されるには、Windows を再起動する必要がある。

## EXAMPLES

### 例 1

```powershell
Get-WUKeyboardRemapping
```

構成されている全てのキーボードのスキャンコードの割り当てを取得する。

## PARAMETERS

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### PSWinUtil.KeyboardRemapping

## NOTES

## RELATED LINKS
