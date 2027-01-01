---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUAndroidEmulator
---

# Install-WUAndroidEmulator

## SYNOPSIS

Android Emulator のパッケージがない場合又はバージョンを要求した場合に、そのパッケージをインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUAndroidEmulator [[-Version] <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Android CLI が選択した Android Emulator のパッケージを $env:ANDROID_HOME にインストールする。バージョンを明示的に指定した場合は、別のバージョンがあってもインストールする。

## EXAMPLES

### 例 1

```powershell
Install-WUAndroidEmulator
```

emulator.exe がない場合に、Android Emulator のパッケージをインストールする。

### 例 2

```powershell
Install-WUAndroidEmulator -Version '37.1.11'
```

Android Emulator のバージョン 37.1.11 をインストールする。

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

### -Version

インストールする Android Emulator のパッケージのバージョンを、三つの部分から成る形式で指定する。省略した場合は、Android CLI が現在のパッケージのバージョンを選択し、既存のエミュレーターはそのまま残す。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- EmulatorVersion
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

### None

## NOTES

## RELATED LINKS
