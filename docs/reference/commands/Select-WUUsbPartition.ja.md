---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Select-WUUsbPartition
---

# Select-WUUsbPartition

## SYNOPSIS

USB ディスク上のパーティションを選択する。

## SYNTAX

### Letter

```
Select-WUUsbPartition -DriveLetter <string> [<CommonParameters>]
```

### Number

```
Select-WUUsbPartition -DiskNumber <int> -PartitionNumber <int> [<CommonParameters>]
```

## DESCRIPTION

USB ディスク上のパーティションを選択する。

## EXAMPLES

### 例 1

```powershell
Select-WUUsbPartition -DriveLetter E
```

USB ディスク上のパーティションを選択する。

## PARAMETERS

### -DiskNumber

Get-Disk が報告するディスク番号を指定する。

```yaml
Type: System.Int32
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Number
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DriveLetter

USB ボリュームのドライブ文字を、コロンを付けずに指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Letter
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PartitionNumber

Get-Partition が報告するパーティション番号を指定する。

```yaml
Type: System.Int32
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Number
  Position: Named
  IsRequired: true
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

## NOTES

## RELATED LINKS
