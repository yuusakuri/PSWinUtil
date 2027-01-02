---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUAndroidDevice
---

# Get-WUAndroidDevice

## SYNOPSIS

仮想デバイスの作成に使えるAndroidのハードウェアプロファイルのIDを取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidDevice [-Connected] [-First] [<CommonParameters>]
```

## DESCRIPTION

Get-WUAndroidDeviceコマンドレットは、Android SDKのツールで利用可能なハードウェアプロファイルのIDを取得する。ハードウェアプロファイルは、Pixelの電話機など、AVD用のデバイスの構成を表す。

## EXAMPLES

### 例1

```powershell
Get-WUAndroidDevice
```

利用可能なAndroidのハードウェアプロファイルのIDを一覧表示する。

## PARAMETERS

### -Connected

ADBが認識しているデバイスを、接続状態を含めて一覧表示する。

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

### -First

ADBのコマンドを受け付ける準備ができている最初のデバイスを返す。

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

### CommonParameters

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### None

## OUTPUTS

### System.String

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
