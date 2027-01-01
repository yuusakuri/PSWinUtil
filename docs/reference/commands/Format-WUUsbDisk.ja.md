---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Format-WUUsbDisk
---

# Format-WUUsbDisk

## SYNOPSIS

USBディスクを消去し、一つのボリュームとしてフォーマットする。

## SYNTAX

### __AllParameterSets

```
Format-WUUsbDisk [[-DiskNumber] <int>] [-FileSystem <string>] [-PartitionStyle <string>]
 [-DriveLetter <string>] [-FileSystemLabel <string>] [-PassThru] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

USBディスクをオンラインにし、読み取り専用属性を解除し、全てのパーティションを削除し、一つのパーティションを作成してフォーマットし、ドライブ文字を割り当てる。ディスク上の全てのデータは失われる。-Confirm:$falseを指定しない限り、このコマンドは確認を求める。USBで接続されていないディスク及び実行中のWindowsを含むディスクは拒否する。Windowsは32 GBまでのFAT32ボリュームをフォーマットするので、それより大きいディスクのFAT32パーティションは先頭の32000 MBを使う。このコマンドは管理者権限のセッションで実行する。

## EXAMPLES

### 例1

```powershell
Format-WUUsbDisk
```

確認の後、接続されている唯一のUSBディスクを消去し、FAT32でフォーマットする。

### 例2

```powershell
Format-WUUsbDisk -DiskNumber 1 -FileSystem NTFS -FileSystemLabel 'DATA' -Confirm:$false
```

確認を求めずに、USBディスク1を消去し、NTFSでフォーマットする。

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

フォーマットするUSBディスクの番号を、Get-Diskが表示する番号で指定する。省略した場合は、接続されている唯一のUSBディスクをフォーマットする。USBディスクが一つも接続されていない場合又は二つ以上接続されている場合、このコマンドは失敗する。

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

### -DriveLetter

新しいボリュームのドライブ文字を指定する。省略した場合は、Windowsが空いている文字を割り当てる。

```yaml
Type: System.String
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

### -FileSystem

新しいボリュームのファイルシステムを指定する。既定値はFAT32である。

```yaml
Type: System.String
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

### -FileSystemLabel

新しいボリュームのラベルを指定する。FAT32では11文字まで使える。

```yaml
Type: System.String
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

### -PartitionStyle

ディスクのパーティションのスタイルを指定する。既定値はMBRである。

```yaml
Type: System.String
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

### -PassThru

フォーマットしたボリュームを返す。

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

### Microsoft.Management.Infrastructure.CimInstance#ROOT/Microsoft/Windows/Storage/MSFT_Volume

## NOTES

## RELATED LINKS
