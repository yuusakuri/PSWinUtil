---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WUCmdArgument
---

# New-WUCmdArgument

## SYNOPSIS

Creates a cmd.exe argument string for a Windows batch command.

## SYNTAX

### __AllParameterSets

```
New-WUCmdArgument [-CommandPath] <string> [[-ArgumentList] <string[]>] [<CommonParameters>]
```

## DESCRIPTION

Builds the complete cmd.exe argument string for running a .cmd or .bat file with supported argument values. Use the result with ProcessStartInfo.Arguments.

## EXAMPLES

### Example 1

```powershell
New-WUCmdArgument -CommandPath 'C:\Program Files\Tool\tool.cmd' -ArgumentList @('install', 'C:\Program Files\App')
```

Creates the cmd.exe arguments for the tool and its two values.

## PARAMETERS

### -ArgumentList

Specifies the values passed to the batch command.

```yaml
Type: System.String[]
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

### -CommandPath

Specifies the path of the batch command.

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
