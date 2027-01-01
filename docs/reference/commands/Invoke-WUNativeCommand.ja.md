---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Invoke-WUNativeCommand
---

# Invoke-WUNativeCommand

## SYNOPSIS

ネイティブの実行可能ファイル又はバッチコマンドを実行し、終了状態を返す。

## SYNTAX

### __AllParameterSets

```
Invoke-WUNativeCommand [-Command] <string> [[-ArgumentList] <string[]>] [-CaptureOutput]
 [-ContinueExitCodes <int[]>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

実行可能ファイル又は Windows のバッチコマンドを、個別の引数の値で実行する。バッチコマンドは cmd.exe を通して実行し、cmd.exe が確実に保持できない値は拒否する。既定では、出力はコンソールに表示する。CaptureOutput を指定した場合は、代わりに標準出力及び標準エラー出力を結果に含めて返す。失敗した終了コードでは、呼び出し元の ErrorAction の設定に従ってエラーを書き出し、エラー処理で実行が止まらない限り結果も返す。ContinueExitCodes では、成功として扱う終了コードを追加する。

## EXAMPLES

### 例 1

```powershell
Invoke-WUNativeCommand -Command 'git' -ArgumentList @('status', '--short') -CaptureOutput
```

Git の出力及びその終了状態を返す。

### 例 2

```powershell
Invoke-WUNativeCommand -Command 'npm.cmd' -ArgumentList @('install')
```

npm.cmd を実行し、その終了状態を返す。

## PARAMETERS

### -ArgumentList

個別の引数として渡す値を指定する。

```yaml
Type: System.String[]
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

### -CaptureOutput

標準出力及び標準エラー出力を、表示する代わりに結果のプロパティとして返す。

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

### -Command

ネイティブコマンドの名前又はパスを指定する。

```yaml
Type: System.String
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

### -ContinueExitCodes

成功として扱う追加の終了コードを指定する。

```yaml
Type: System.Int32[]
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

### PSWinUtil.NativeCommandResult

## NOTES

## RELATED LINKS
