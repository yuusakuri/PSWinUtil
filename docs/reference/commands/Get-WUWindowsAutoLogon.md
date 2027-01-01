---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUWindowsAutoLogon
---

# Get-WUWindowsAutoLogon

## SYNOPSIS

Reads the Windows automatic logon configuration.

## SYNTAX

### __AllParameterSets

```
Get-WUWindowsAutoLogon [<CommonParameters>]
```

## DESCRIPTION

Gets the enabled state, user name, and optional domain from the Winlogon registry key. The password and LSA private data are never read or returned.

## EXAMPLES

### Example 1

```powershell
Get-WUWindowsAutoLogon
```

Gets the current Windows auto logon configuration.

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### None

## OUTPUTS

### PSWinUtil.WindowsAutoLogon

## NOTES

## RELATED LINKS
