---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUKeyboardRemapping
---

# Get-WUKeyboardRemapping

## SYNOPSIS

Reads configured Windows keyboard scan code remappings.

## SYNTAX

### __AllParameterSets

```
Get-WUKeyboardRemapping [<CommonParameters>]
```

## DESCRIPTION

Reads and validates the machine Scancode Map registry value, then returns each mapping. Windows must be restarted before registry changes affect keyboard input.

## EXAMPLES

### Example 1

```powershell
Get-WUKeyboardRemapping
```

Gets all configured keyboard scan code mappings.

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### None

## OUTPUTS

### PSWinUtil.KeyboardRemapping

## NOTES

## RELATED LINKS
