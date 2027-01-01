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

Windows パッケージマネージャーで、選択したメジャーリリースの .NET SDK をインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUDotNetSdk [[-MajorVersion] <int>] [[-Version] <string>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

選択したメジャーリリースの .NET SDK をインストールする。既定のパッケージは、現在の長期サポート（LTS）リリースである Microsoft.DotNet.SDK.10 である。

## EXAMPLES

### 例 1

```powershell
Install-WUDotNetSdk
```

WinGet が提供する最新の .NET 10 SDK をインストールする。

### 例 2

```powershell
Install-WUDotNetSdk -MajorVersion 10 -Version '10.0.100'
```

.NET SDK のバージョン 10.0.100 をインストールする。

### 例 3

```powershell
Install-WUDotNetSdk -MajorVersion 8
```

.NET 8 を引き続き対象とするプロジェクトのために、WinGet が提供する最新の .NET 8 SDK をインストールする。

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

.NET SDK のメジャーバージョンを指定する。既定値は 10 である。古いメジャーバージョンは、プロジェクトで必要な場合にだけ指定する。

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

選択したメジャーリリース内の SDK の正確なバージョンを指定する。既定値は、そのリリースについて WinGet が提供する最新のバージョンである。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
