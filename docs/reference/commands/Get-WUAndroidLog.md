---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUAndroidLog
---

# Get-WUAndroidLog

## SYNOPSIS

Reads the log buffers on an Android device.

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidLog [[-Serial] <string>] [<CommonParameters>]
```

## DESCRIPTION

Reads the log buffers on an Android device.

## EXAMPLES

### Example 1

```powershell
Get-WUAndroidLog
```

Reads the log buffers on an Android device.

## PARAMETERS

### -Serial

Specifies the ADB device serial.

```yaml
Type: System.String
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
