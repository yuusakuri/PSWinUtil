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

利用可能なAndroidエミュレーターのコンソールポートを取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidEmulatorPort [[-Count] <int>] [<CommonParameters>]
```

## DESCRIPTION

PATHにadb.exeが必要である。5554から5682までの重複しない偶数のコンソールポートを、要求した数だけ昇順で返す。adbがそのポートのエミュレーターのシリアル番号を報告する場合、又はそのコンソールポート若しくは隣のadbのTCPポートをIPv4若しくはIPv6のループバックアドレスで排他的にバインドできない場合、そのポートは利用できない。利用可能なポートが要求した数より少ない場合は、例外をスローする。

## EXAMPLES

### 例1

```powershell
$port = Get-WUAndroidEmulatorPort
Start-WUAndroidEmulator -Name 'Example_API_35' -Port $port
```

最初に利用可能なエミュレーターのコンソールポートでExample_API_35を起動する。

### 例2

```powershell
Get-WUAndroidEmulatorPort -Count 3
```

重複しない三つの利用可能なエミュレーターのコンソールポートを取得する。

## PARAMETERS

### -Count

返す利用可能なコンソールポートの数を、1から64までの範囲で指定する。既定値は1である。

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

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### None

## OUTPUTS

### System.Int32

## NOTES

## RELATED LINKS
