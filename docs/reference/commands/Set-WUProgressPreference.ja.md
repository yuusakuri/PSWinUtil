---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Set-WUProgressPreference
---

# Set-WUProgressPreference

## SYNOPSIS

現在の PowerShell のセッションの進行状況の設定を設定する。

## SYNTAX

### __AllParameterSets

```
Set-WUProgressPreference [-Value] <ActionPreference> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

要求した値をグローバルな ProgressPreference 変数に代入し、現在の PowerShell のセッションの全てのコマンドがその値に従うようにする。SilentlyContinue は進行状況バーを止め、Windows PowerShell 5.1 が Invoke-WebRequest などのコマンドに加える大きな描画のコストをなくす。スクリプトの中で ProgressPreference に代入しても、そのスクリプト及びそこから呼び出すコマンドにしか及ばないので、セッション全体を一度に変えるにはこのコマンドを使う。

## EXAMPLES

### 例 1

```powershell
Set-WUProgressPreference -Value SilentlyContinue
```

現在の PowerShell のセッションの進行状況バーを止める。

### 例 2

```powershell
Set-WUProgressPreference -Value Continue
```

現在の PowerShell のセッションで、進行状況バーを再び表示する。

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

### -Value

SilentlyContinue、Continue などの PowerShell の動作の設定を指定する。

```yaml
Type: System.Management.Automation.ActionPreference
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
