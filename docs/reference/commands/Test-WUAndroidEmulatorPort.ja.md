---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUAndroidEmulatorPort
---

# Test-WUAndroidEmulatorPort

## SYNOPSIS

Android エミュレーターのコンソールポートが利用可能かをテストする。

## SYNTAX

### __AllParameterSets

```
Test-WUAndroidEmulatorPort [-Port] <int[]> [<CommonParameters>]
```

## DESCRIPTION

PATH に adb.exe が必要である。指定した各コンソールポートについて、入力の順序で一つの Boolean を返す。adb がそのポートのエミュレーターのシリアル番号を報告する場合、又はそのコンソールポート若しくは隣の adb の TCP ポートを IPv4 若しくは IPv6 のループバックアドレスで排他的にバインドできない場合、そのポートは利用できない。

## EXAMPLES

### 例 1

```powershell
Test-WUAndroidEmulatorPort -Port 5554
```

コンソールポート 5554 が利用可能かを返す。

### 例 2

```powershell
5554, 5556, 5558 | Test-WUAndroidEmulatorPort
```

指定した各コンソールポートについて、一つの Boolean 値を返す。

## PARAMETERS

### -Port

5554 から 5682 までの一つ以上の偶数の Android エミュレーターのコンソールポートを指定する。パイプラインからの入力を受け付ける。

```yaml
Type: System.Int32[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.Int32

## OUTPUTS

### System.Boolean

## NOTES

## RELATED LINKS
