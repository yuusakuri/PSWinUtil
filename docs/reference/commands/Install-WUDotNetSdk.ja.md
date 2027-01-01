---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUDotNetSdk
---

# Install-WUDotNetSdk

## SYNOPSIS

Windowsパッケージマネージャーで、選択したメジャーリリースの.NET SDKをインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUDotNetSdk [[-MajorVersion] <int>] [[-Version] <string>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

選択したメジャーリリースの.NET SDKをインストールする。既定のパッケージは、現在の長期サポート（LTS）リリースであるMicrosoft.DotNet.SDK.10である。

## EXAMPLES

### 例1

```powershell
Install-WUDotNetSdk
```

WinGetが提供する最新の.NET 10 SDKをインストールする。

### 例2

```powershell
Install-WUDotNetSdk -MajorVersion 10 -Version '10.0.100'
```

.NET SDKのバージョン10.0.100をインストールする。

### 例3

```powershell
Install-WUDotNetSdk -MajorVersion 8
```

.NET 8を引き続き対象とするプロジェクトのために、WinGetが提供する最新の.NET 8 SDKをインストールする。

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

### -MajorVersion

.NET SDKのメジャーバージョンを指定する。既定値は10である。古いメジャーバージョンは、プロジェクトで必要な場合にだけ指定する。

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

### -Version

選択したメジャーリリース内のSDKの正確なバージョンを指定する。既定値は、そのリリースについてWinGetが提供する最新のバージョンである。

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

## OUTPUTS

## NOTES

## RELATED LINKS
