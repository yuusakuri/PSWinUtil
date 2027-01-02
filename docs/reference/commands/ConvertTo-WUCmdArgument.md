---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUCmdArgument
---

# ConvertTo-WUCmdArgument

## SYNOPSIS

Quotes supported argument values for a Windows batch command.

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUCmdArgument [-Argument] <string[]> [<CommonParameters>]
```

## DESCRIPTION

Formats values passed to a .cmd or .bat file through cmd.exe. Values containing characters that cmd.exe expands or cannot reliably preserve are rejected.

## EXAMPLES

### Example 1

```powershell
'install', 'C:\Program Files\App' | ConvertTo-WUCmdArgument
```

Quotes each supported value as a separate batch command argument.

## PARAMETERS

### -Argument

Specifies one or more batch command argument values.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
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

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
