---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Repair-WUUsbDisk
---

# Repair-WUUsbDisk

## SYNOPSIS

オフライン又は読み取り専用の USB ディスクを、再びアクセスできるようにする。

## SYNTAX

### __AllParameterSets

```
Repair-WUUsbDisk [[-DiskNumber] <int[]>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

各 USB ディスク及びそのパーティションをオンラインにし、ディスクの読み取り専用属性を解除し、ドライブ文字のない各データパーティションにドライブ文字を割り当てる。既存のデータは残す。DiskNumber を省略した場合は、接続されている全ての USB ディスクを修復する。USB で接続されていないディスクは拒否する。このコマンドは管理者権限のセッションで実行する。パーティションテーブル又はファイルシステムが壊れている場合は、Format-WUUsbDisk を使う。

## EXAMPLES

### 例 1

```powershell
Repair-WUUsbDisk
```

接続されている全ての USB ディスクを修復する。

### 例 2

```powershell
Repair-WUUsbDisk -DiskNumber 1
```

USB ディスク 1 をオンラインにし、読み取り専用属性を解除し、足りないドライブ文字を割り当てる。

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

### -DiskNumber

修復する USB ディスクの番号を、Get-Disk が表示する番号で指定する。

```yaml
Type: System.Int32[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Number
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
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

### System.Int32

## OUTPUTS

### None

## NOTES

## RELATED LINKS
