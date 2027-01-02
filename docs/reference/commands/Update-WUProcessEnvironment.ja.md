---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Update-WUProcessEnvironment
---

# Update-WUProcessEnvironment

## SYNOPSIS

Machine及びUserの環境変数を、現在のPowerShellのプロセスに読み込み直す。

## SYNTAX

### __AllParameterSets

```
Update-WUProcessEnvironment [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Machine及びUserの環境変数から、現在のPowerShellのプロセスを更新する。同じ名前の場合は、Userの値がMachineの値より優先される。展開可能な値は、それぞれのWindowsの環境ブロックを使う。Machine及びUserのPATHの値は、この順序で結合する。現在のプロセスにだけ存在する変数は残す。

## EXAMPLES

### 例1

```powershell
Update-WUProcessEnvironment
```

永続的な環境変数から、現在のプロセスの環境を更新する。

### 例2

```powershell
Update-WUProcessEnvironment -WhatIf
```

現在のプロセスの環境を更新するかを表示する。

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
