---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Disable-WUCommandOverride
---

# Disable-WUCommandOverride

## SYNOPSIS

コマンドの上書きを無効にする。

## SYNTAX

### __AllParameterSets

```
Disable-WUCommandOverride [-Name] <string[]> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

要求した各コマンドの PSWinUtil のプロキシ関数を PowerShell のセッションから削除し、PowerShell がそのコマンドを元のコマンドレット及び元の既定値で解決するようにする。Get-Content、Set-Content、Add-Content 及び Out-File を、単独で又はまとめて要求できる。既に無効になっているコマンドはそのままにし、要求していないコマンドは変更しない。

## EXAMPLES

### 例 1

```powershell
Disable-WUCommandOverride -Name Get-Content
```

Get-Content を元のコマンドレットで解決する。

### 例 2

```powershell
Disable-WUCommandOverride -Name Get-Content, Set-Content, Add-Content, Out-File
```

上書きした全てのコマンドを、それぞれ元のコマンドレットで解決する。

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

Get-Content、Set-Content、Add-Content 及び Out-File のうち一つ以上を指定する。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### None

## NOTES

## RELATED LINKS
