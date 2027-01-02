---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUAndroidCommandLineTool
---

# Install-WUAndroidCommandLineTool

## SYNOPSIS

Android SDK Command-Line Toolsのパッケージをインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUAndroidCommandLineTool [[-Version] <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

$env:ANDROID_HOMEにsdkmanager.batがない場合に、Android CLIが選択した、要求されたCommand-Line Toolsのパッケージをインストールする。

## EXAMPLES

### 例1

```powershell
Install-WUAndroidCommandLineTool
```

sdkmanager.batがない場合に、最新のCommand-Line Toolsのパッケージをインストールする。

### 例2

```powershell
Install-WUAndroidCommandLineTool -Version '22.0'
```

sdkmanager.batがない場合に、Command-Line Toolsのバージョン22.0をインストールする。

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

latest、22.0など、Command-Line Toolsのパッケージのバージョンを指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- CommandLineToolsVersion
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

### None

## NOTES

## RELATED LINKS
