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

一つ以上のローカルのAndroid仮想デバイスを起動する。

## SYNTAX

### __AllParameterSets

```
Start-WUAndroidEmulator [[-Name] <string[]>] [[-Port] <int>] [[-TimeoutSeconds] <int>] [-NoWait]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

PATHにemulator.exe及びadb.exeが必要である。重複しない利用可能なポートを割り当て、選択した仮想デバイスを起動する。Nameを省略した場合は、全てのローカルの仮想デバイスを起動する。既定では、選択した全てのデバイスがadbから利用できるようになるまで最大TimeoutSeconds秒待ち、そのプロセスを返す。

## EXAMPLES

### 例1

```powershell
Start-WUAndroidEmulator -Name 'Pixel_API_35'
```

自動的に選択したポートでPixel_API_35を起動し、adbから利用できるようになるまで待つ。

### 例2

```powershell
Start-WUAndroidEmulator -Name 'Example_API_35' -Port 5554
```

シリアル番号emulator-5554でExample_API_35を起動し、adbから利用できるようになるまで待つ。

### 例3

```powershell
Start-WUAndroidEmulator -Name 'Example_API_35' -NoWait
```

自動的に選択したポートでExample_API_35を起動し、すぐに制御を戻す。

### 例4

```powershell
Start-WUAndroidEmulator -Name 'Phone API 35', 'Tablet API 35'
```

指定した二つの仮想デバイスを、自動的に選択した別々のポートで起動し、両方がadbから利用できるようになるまで待つ。

### 例5

```powershell
Start-WUAndroidEmulator
```

全てのローカルのAndroid仮想デバイスを起動し、全てのデバイスがadbから利用できるようになるまで待つ。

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

Get-WUAndroidEmulatorが返す一つ以上のAndroid仮想デバイスの名前を指定する。動的なタブ補完をサポートする。省略した場合は、全てのローカルの仮想デバイスを起動する。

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

5554から5682までの偶数のコンソールポートを指定する。Nameをちょうど一つ指定する必要がある。省略した場合は、利用可能なポートを昇順で選択する。指定したポートが利用できない場合、又は選択したデバイスに対して利用可能なポートが足りない場合は、プロセスを起動する前に例外をスローする。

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

### -TimeoutSeconds

最大の待ち時間を秒単位で指定する。既定値は300である。

```yaml
Type: System.Int32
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

### System.Diagnostics.Process

## NOTES

## RELATED LINKS
