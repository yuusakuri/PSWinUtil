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

USB ディスクを消去し、一つのボリュームとしてフォーマットする。

## SYNTAX

### __AllParameterSets

```
Format-WUUsbDisk [[-DiskNumber] <int>] [-FileSystem <string>] [-PartitionStyle <string>]
 [-DriveLetter <string>] [-FileSystemLabel <string>] [-PassThru] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

USB ディスクをオンラインにし、読み取り専用属性を解除し、全てのパーティションを削除し、一つのパーティションを作成してフォーマットし、ドライブ文字を割り当てる。ディスク上の全てのデータは失われる。-Confirm:$false を指定しない限り、このコマンドは確認を求める。USB で接続されていないディスク及び実行中の Windows を含むディスクは拒否する。Windows は 32 GB までの FAT32 ボリュームをフォーマットするので、それより大きいディスクの FAT32 パーティションは先頭の 32000 MB を使う。このコマンドは管理者権限のセッションで実行する。

## EXAMPLES

### 例 1

```powershell
Format-WUUsbDisk
```

確認の後、接続されている唯一の USB ディスクを消去し、FAT32 でフォーマットする。

### 例 2

```powershell
Format-WUUsbDisk -DiskNumber 1 -FileSystem NTFS -FileSystemLabel 'DATA' -Confirm:$false
```

確認を求めずに、USB ディスク 1 を消去し、NTFS でフォーマットする。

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

フォーマットする USB ディスクの番号を、Get-Disk が表示する番号で指定する。省略した場合は、接続されている唯一の USB ディスクをフォーマットする。USB ディスクが一つも接続されていない場合又は二つ以上接続されている場合、このコマンドは失敗する。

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

新しいボリュームのドライブ文字を指定する。省略した場合は、Windows が空いている文字を割り当てる。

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

新しいボリュームのファイルシステムを指定する。既定値は FAT32 である。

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

新しいボリュームのラベルを指定する。FAT32 では 11 文字まで使える。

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

ディスクのパーティションのスタイルを指定する。既定値は MBR である。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### Microsoft.Management.Infrastructure.CimInstance#ROOT/Microsoft/Windows/Storage/MSFT_Volume

## NOTES

## RELATED LINKS
