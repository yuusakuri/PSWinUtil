---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUAndroidEmulatorPort
---

# Get-WUAndroidEmulatorPort

## SYNOPSIS

利用可能な Android エミュレーターのコンソールポートを取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidEmulatorPort [[-Count] <int>] [<CommonParameters>]
```

## DESCRIPTION

PATH に adb.exe が必要である。5554 から 5682 までの重複しない偶数のコンソールポートを、要求した数だけ昇順で返す。adb がそのポートのエミュレーターのシリアル番号を報告する場合、又はそのコンソールポート若しくは隣の adb の TCP ポートを IPv4 若しくは IPv6 のループバックアドレスで排他的にバインドできない場合、そのポートは利用できない。利用可能なポートが要求した数より少ない場合は、例外をスローする。

## EXAMPLES

### 例 1

```powershell
$port = Get-WUAndroidEmulatorPort
Start-WUAndroidEmulator -Name 'Example_API_35' -Port $port
```

最初に利用可能なエミュレーターのコンソールポートで Example_API_35 を起動する。

### 例 2

```powershell
Get-WUAndroidEmulatorPort -Count 3
```

重複しない三つの利用可能なエミュレーターのコンソールポートを取得する。

## PARAMETERS

### -Count

返す利用可能なコンソールポートの数を、1 から 64 までの範囲で指定する。既定値は 1 である。

```yaml
Type: System.Int32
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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### System.Int32

## NOTES

## RELATED LINKS
