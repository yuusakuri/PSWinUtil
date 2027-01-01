---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WUBootableUsbDisk
---

# New-WUBootableUsbDisk

## SYNOPSIS

Writes an ISO image to a USB disk to create UEFI boot media.

## SYNTAX

### __AllParameterSets

```
New-WUBootableUsbDisk [-ImagePath] <string> [[-DiskNumber] <int>] [-PassThru] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

Mounts the ISO image, erases the USB disk, creates one FAT32 partition on an MBR disk, and copies the ISO content to it. All data on the disk is lost. The command asks for confirmation unless -Confirm:$false is specified. The ISO image is checked before the disk is erased: it must contain a UEFI boot loader in EFI\BOOT and fit on the partition. A sources\install.wim file larger than 4 GB is split into install.swm files; any other file larger than 4 GB is rejected. The volume label is taken from the first 11 characters of the ISO label. The media boots on UEFI firmware only. Legacy BIOS boot and sector-by-sector image writing are not supported. A disk that is not connected through USB, or that contains the running Windows installation, is rejected. Run this command in an elevated session.

## EXAMPLES

### Example 1

```powershell
New-WUBootableUsbDisk -ImagePath '.\ubuntu-24.04-live-server-amd64.iso'
```

Erases the only connected USB disk and writes the ISO image to it after confirmation.

### Example 2

```powershell
New-WUBootableUsbDisk -ImagePath '.\ubuntu-24.04-live-server-amd64.iso' -DiskNumber 1 -Confirm:$false
```

Erases USB disk 1 and writes the ISO image to it without asking for confirmation.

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

Specifies the number of the USB disk to write, as shown by Get-Disk. When omitted, the only connected USB disk is written. The command fails when no USB disk or more than one USB disk is connected.

```yaml
Type: System.Int32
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

### -ImagePath

Specifies the path of the ISO image. Wildcard characters are not interpreted.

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

### -PassThru

Returns the volume that contains the copied ISO content.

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

### None

## OUTPUTS

### Microsoft.Management.Infrastructure.CimInstance#ROOT/Microsoft/Windows/Storage/MSFT_Volume

## NOTES

## RELATED LINKS
