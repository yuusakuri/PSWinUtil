---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-SystemArchitecture
---

# Get-SystemArchitecture

## SYNOPSIS

Gets the Windows system architecture.

## SYNTAX

### __AllParameterSets

```
Get-SystemArchitecture [<CommonParameters>]
```

## DESCRIPTION

Returns the system architecture detected from the Windows environment and operating system bitness.

## EXAMPLES

### Example 1

```powershell
Get-SystemArchitecture
```

Returns the current system architecture.

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### None

## OUTPUTS

### System.Runtime.InteropServices.Architecture

## NOTES

## RELATED LINKS
