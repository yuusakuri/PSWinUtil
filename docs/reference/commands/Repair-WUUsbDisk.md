---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Repair-WUUsbDisk
---

# Repair-WUUsbDisk

## SYNOPSIS

Makes offline or read-only USB disks accessible again.

## SYNTAX

### __AllParameterSets

```
Repair-WUUsbDisk [[-DiskNumber] <int[]>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Brings each USB disk and its partitions online, clears the read-only attribute of the disk, and assigns a drive letter to each data partition that has none. Existing data is kept. When DiskNumber is omitted, every connected USB disk is repaired. A disk that is not connected through USB is rejected. Run this command in an elevated session. Use Format-WUUsbDisk when the partition table or file system is damaged.

## EXAMPLES

### Example 1

```powershell
Repair-WUUsbDisk
```

Repairs every connected USB disk.

### Example 2

```powershell
Repair-WUUsbDisk -DiskNumber 1
```

Brings USB disk 1 online, clears its read-only attribute, and assigns missing drive letters.

## PARAMETERS

### -Confirm

Prompts you for confirmation before running the cmdlet.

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

Specifies the numbers of the USB disks to repair, as shown by Get-Disk.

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

Shows what would happen if the cmdlet runs. The cmdlet is not run.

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

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.Int32

## OUTPUTS

### None

## NOTES

## RELATED LINKS
