---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Remove-WUKeyboardRemapping
---

# Remove-WUKeyboardRemapping

## SYNOPSIS

Windows のキーボードのスキャンコードの割り当てを削除する。

## SYNTAX

### BySource (Default)

```
Remove-WUKeyboardRemapping -SourceScanCode <ushort> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### All

```
Remove-WUKeyboardRemapping -All [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

一つの変換元のスキャンコードの割り当て又は Scancode Map のレジストリ値全体を削除する。その他の有効な割り当ては残す。変更がキーボードの入力に反映されるには、Windows を再起動する必要がある。このコマンドは、管理者権限のプロセスを開始しない。

## EXAMPLES

### 例 1

```powershell
Remove-WUKeyboardRemapping -SourceScanCode 58
```

Caps Lock のスキャンコードの割り当てを削除する。

### 例 2

```powershell
Remove-WUKeyboardRemapping -All
```

全てのキーボードのスキャンコードの割り当てを削除する。

## PARAMETERS

### -All

Scancode Map のレジストリ値全体を削除する。

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: All
  Position: Named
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

### -SourceScanCode

削除する、変換元のスキャンコードの割り当てを指定する。

```yaml
Type: System.UInt16
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: BySource
  Position: Named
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
