---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUCommand
---

# Test-WUCommand

## SYNOPSIS

Tests whether a command is available.

## SYNTAX

### __AllParameterSets

```
Test-WUCommand [-Name] <string[]> [<CommonParameters>]
```

## DESCRIPTION

Returns whether PowerShell can resolve each specified command name.

## EXAMPLES

### Example 1

```powershell
Test-WUCommand -Name 'git'
```

Returns True when git is available on PATH.

## PARAMETERS

### -Name

Specifies one or more command names to find.

```yaml
Type: System.String[]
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### System.Boolean

## NOTES

## RELATED LINKS
