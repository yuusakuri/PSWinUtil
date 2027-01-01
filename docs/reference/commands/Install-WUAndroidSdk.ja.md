---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: https://developer.android.com/tools/variables
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUAndroidSdk
---

# Install-WUAndroidSdk

## SYNOPSIS

Android CLI、SDK Platform、Build Tools、Platform Tools、Emulator及びCommand-Line Toolsをインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUAndroidSdk [[-PlatformVersion] <int>] [[-BuildToolsVersion] <string>]
 [[-CommandLineToolsVersion] <string>] [[-PlatformToolsVersion] <string>]
 [[-EmulatorVersion] <string>] [[-PlatformPackageVersion] <string>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

SDKを$env:ANDROID_HOMEの下にインストールする。$env:ANDROID_HOMEが設定されていない場合は$env:LOCALAPPDATA\Android\Sdkを使う。APIレベル及びSDKのコンポーネントのバージョンは、パラメーターで選択できる。User及び現在のProcessのスコープに$env:ANDROID_HOME及び$env:PATHを設定する。

## EXAMPLES

### 例1

```powershell
Install-WUAndroidSdk
```

$env:ANDROID_HOME又はWindowsの標準のSDKの場所を使い、最新の安定版のSDK Platform及びBuild Toolsをインストールする。

### 例2

```powershell
Install-WUAndroidSdk -PlatformVersion 36 -BuildToolsVersion '36.0.0'
```

選択したSDKの場所に、AndroidのAPIレベル36及びBuild Tools 36.0.0をインストールする。

### 例3

```powershell
Install-WUAndroidSdk -PlatformVersion 36 -BuildToolsVersion '36.0.0' -CommandLineToolsVersion '22.0' -PlatformPackageVersion '2.0.0' -PlatformToolsVersion '37.0.1' -EmulatorVersion '37.1.11'
```

要求したSDKのコンポーネントについて、指定したバージョンが利用可能な場合にインストールする。

## PARAMETERS

### -BuildToolsVersion

Android SDK Build Toolsのバージョンを、三つの部分から成る形式で指定する。省略した場合は、利用可能な安定版の最も大きいバージョンを使う。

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

### -CommandLineToolsVersion

cmdline-tools/VERSIONにある安定版のCommand-Line Toolsのパッケージの識別子を、22.0などの形式で指定する。既定値はlatestである。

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

### -EmulatorVersion

android sdk listが報告する、三つの部分から成るエミュレーターのパッケージのバージョンを指定する。省略した場合は、エミュレーターがない場合にだけ、最新の安定版をインストールする。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PlatformPackageVersion

android sdk listが報告する、三つの部分から成るSDK Platformのパッケージのバージョンを、PlatformVersionのAPIレベルとは別に指定する。省略した場合は、そのAPIのSDK Platformがない場合にだけ、最新の安定版のパッケージをインストールする。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PlatformToolsVersion

android sdk listが報告する、三つの部分から成るplatform-toolsのパッケージのバージョンを指定する。省略した場合は、Platform Toolsがない場合にだけ、最新の安定版をインストールする。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PlatformVersion

Android SDK PlatformのAPIレベルを指定する。省略した場合は、利用可能な安定版の最も大きいAPIレベルを使う。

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

### System.IO.DirectoryInfo

## NOTES

## RELATED LINKS

- [https://developer.android.com/tools/variables](https://developer.android.com/tools/variables)
- [https://developer.android.com/studio/emulator_archive](https://developer.android.com/studio/emulator_archive)
