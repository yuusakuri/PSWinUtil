---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Assert-WUCommand
---

# Assert-WUCommand

## SYNOPSIS

Throws when a named command is unavailable on PATH.

## SYNTAX

### __AllParameterSets

```
Assert-WUCommand [-Name] <string[]> [<CommonParameters>]
```

## DESCRIPTION

Throws an error when PowerShell cannot resolve any specified command name.

## EXAMPLES

### Example 1

```powershell
Assert-WUCommand -Name 'git'
```

Throws when git is unavailable on PATH.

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

## NOTES

## RELATED LINKS
