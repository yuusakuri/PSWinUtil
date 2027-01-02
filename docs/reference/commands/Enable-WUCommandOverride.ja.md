---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Enable-WUCommandOverride
---

# Enable-WUCommandOverride

## SYNOPSIS

コマンドの上書きを有効にする。

## SYNTAX

### __AllParameterSets

```
Enable-WUCommandOverride [-Name] <string[]> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

要求した各コマンドのPSWinUtilのプロキシ関数をPowerShellのセッションに配置し、そのコマンドが再びPSWinUtilの既定値であるUTF-8及びLFを使うようにする。Get-Content、Set-Content、Add-Content及びOut-Fileを、単独で又はまとめて要求できる。既に有効になっているコマンドはそのままにし、要求していないコマンドは変更しない。

## EXAMPLES

### 例1

```powershell
Enable-WUCommandOverride -Name Get-Content
```

再びPSWinUtilのGet-Contentの動作を使う。

### 例2

```powershell
Enable-WUCommandOverride -Name Get-Content, Set-Content, Add-Content, Out-File
```

上書きした全てのコマンドで、再びPSWinUtilの動作を使う。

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

Get-Content、Set-Content、Add-Content及びOut-Fileのうち一つ以上を指定する。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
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

### System.String

## OUTPUTS

### None

## NOTES

## RELATED LINKS
