---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUAndroidSdkPlatform
---

# Install-WUAndroidSdkPlatform

## SYNOPSIS

API レベルの Android SDK Platform のパッケージをインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUAndroidSdkPlatform [-ApiVersion] <string> [[-PackageVersion] <string>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Android CLI が選択した Android SDK Platform のパッケージを $env:ANDROID_HOME にインストールする。パッケージのバージョンを明示的に指定した場合は、別のバージョンがあってもインストールする。

## EXAMPLES

### 例 1

```powershell
Install-WUAndroidSdkPlatform -ApiVersion 36
```

API レベル 36 の SDK Platform のパッケージがない場合にインストールする。

### 例 2

```powershell
Install-WUAndroidSdkPlatform -ApiVersion 36 -PackageVersion '2.0.0'
```

API レベル 36 の SDK Platform のパッケージのバージョン 2.0.0 をインストールする。

## PARAMETERS

### -ApiVersion

SDK Platform のパッケージの Android の API レベルを指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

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

### -PackageVersion

インストールする SDK Platform のパッケージのバージョンを、三つの部分から成る形式で指定する。省略した場合は、既存の android.jar をそのまま残す。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PlatformPackageVersion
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

### None

## NOTES

## RELATED LINKS
