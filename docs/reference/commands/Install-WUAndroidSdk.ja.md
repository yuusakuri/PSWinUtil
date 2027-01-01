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

Android CLI、SDK Platform、Build Tools、Platform Tools、Emulator 及び Command-Line Tools をインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUAndroidSdk [[-PlatformVersion] <int>] [[-BuildToolsVersion] <string>]
 [[-CommandLineToolsVersion] <string>] [[-PlatformToolsVersion] <string>]
 [[-EmulatorVersion] <string>] [[-PlatformPackageVersion] <string>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

SDK を $env:ANDROID_HOME の下にインストールする。$env:ANDROID_HOME が設定されていない場合は $env:LOCALAPPDATA\Android\Sdk を使う。API レベル及び SDK のコンポーネントのバージョンは、パラメーターで選択できる。User 及び現在の Process のスコープに $env:ANDROID_HOME 及び $env:PATH を設定する。

## EXAMPLES

### 例 1

```powershell
Install-WUAndroidSdk
```

$env:ANDROID_HOME 又は Windows の標準の SDK の場所を使い、最新の安定版の SDK Platform 及び Build Tools をインストールする。

### 例 2

```powershell
Install-WUAndroidSdk -PlatformVersion 36 -BuildToolsVersion '36.0.0'
```

選択した SDK の場所に、Android の API レベル 36 及び Build Tools 36.0.0 をインストールする。

### 例 3

```powershell
Install-WUAndroidSdk -PlatformVersion 36 -BuildToolsVersion '36.0.0' -CommandLineToolsVersion '22.0' -PlatformPackageVersion '2.0.0' -PlatformToolsVersion '37.0.1' -EmulatorVersion '37.1.11'
```

要求した SDK のコンポーネントについて、指定したバージョンが利用可能な場合にインストールする。

## PARAMETERS

### -BuildToolsVersion

Android SDK Build Tools のバージョンを、三つの部分から成る形式で指定する。省略した場合は、利用可能な安定版の最も大きいバージョンを使う。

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

cmdline-tools/VERSION にある安定版の Command-Line Tools のパッケージの識別子を、22.0 などの形式で指定する。既定値は latest である。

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

android sdk list が報告する、三つの部分から成るエミュレーターのパッケージのバージョンを指定する。省略した場合は、エミュレーターがない場合にだけ、最新の安定版をインストールする。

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

android sdk list が報告する、三つの部分から成る SDK Platform のパッケージのバージョンを、PlatformVersion の API レベルとは別に指定する。省略した場合は、その API の SDK Platform がない場合にだけ、最新の安定版のパッケージをインストールする。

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

android sdk list が報告する、三つの部分から成る platform-tools のパッケージのバージョンを指定する。省略した場合は、Platform Tools がない場合にだけ、最新の安定版をインストールする。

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

Android SDK Platform の API レベルを指定する。省略した場合は、利用可能な安定版の最も大きい API レベルを使う。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### System.IO.DirectoryInfo

## NOTES

## RELATED LINKS

- [https://developer.android.com/tools/variables](https://developer.android.com/tools/variables)
- [https://developer.android.com/studio/emulator_archive](https://developer.android.com/studio/emulator_archive)
