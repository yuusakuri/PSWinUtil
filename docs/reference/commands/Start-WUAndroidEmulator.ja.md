---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Start-WUAndroidEmulator
---

# Start-WUAndroidEmulator

## SYNOPSIS

一つ以上のローカルの Android 仮想デバイスを起動する。

## SYNTAX

### __AllParameterSets

```
Start-WUAndroidEmulator [[-Name] <string[]>] [[-Port] <int>] [-NoWait] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

PATH に emulator.exe 及び adb.exe が必要である。重複しない利用可能なポートを割り当て、選択した仮想デバイスを起動する。Name を省略した場合は、全てのローカルの仮想デバイスを起動する。既定では、選択した全てのデバイスが adb から利用できるようになるまで最大 5 分待ち、そのプロセスを返す。

## EXAMPLES

### 例 1

```powershell
Start-WUAndroidEmulator -Name 'Pixel_API_35'
```

自動的に選択したポートで Pixel_API_35 を起動し、adb から利用できるようになるまで待つ。

### 例 2

```powershell
Start-WUAndroidEmulator -Name 'Example_API_35' -Port 5554
```

シリアル番号 emulator-5554 で Example_API_35 を起動し、adb から利用できるようになるまで待つ。

### 例 3

```powershell
Start-WUAndroidEmulator -Name 'Example_API_35' -NoWait
```

自動的に選択したポートで Example_API_35 を起動し、すぐに制御を戻す。

### 例 4

```powershell
Start-WUAndroidEmulator -Name 'Phone API 35', 'Tablet API 35'
```

指定した二つの仮想デバイスを、自動的に選択した別々のポートで起動し、両方が adb から利用できるようになるまで待つ。

### 例 5

```powershell
Start-WUAndroidEmulator
```

全てのローカルの Android 仮想デバイスを起動し、全てのデバイスが adb から利用できるようになるまで待つ。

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

### -Name

Get-WUAndroidEmulator が返す一つ以上の Android 仮想デバイスの名前を指定する。動的なタブ補完をサポートする。省略した場合は、全てのローカルの仮想デバイスを起動する。

```yaml
Type: System.String[]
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

### -NoWait

選択した全てのデバイスを起動した直後に、全てのプロセスを返す。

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

### -Port

5554 から 5682 までの偶数のコンソールポートを指定する。Name をちょうど一つ指定する必要がある。省略した場合は、利用可能なポートを昇順で選択する。指定したポートが利用できない場合、又は選択したデバイスに対して利用可能なポートが足りない場合は、プロセスを起動する前に例外をスローする。

```yaml
Type: System.Int32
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

### System.Diagnostics.Process

## NOTES

## RELATED LINKS
