---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUCommandLineArgument
---

# ConvertTo-WUCommandLineArgument

## SYNOPSIS

Quotes an argument for a Windows executable command line.

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUCommandLineArgument [-Argument] <string> [-AlwaysQuote] [<CommonParameters>]
```

## DESCRIPTION

Formats one argument for an executable that follows the standard Windows argument parsing rules. Backslashes before quotation marks and at the end of a quoted argument are escaped.

## EXAMPLES

### Example 1

```powershell
ConvertTo-WUCommandLineArgument -Argument 'C:\Program Files\Example\app.exe' -AlwaysQuote
```

Returns a quoted executable path.

## PARAMETERS

### -AlwaysQuote

Encloses the argument in quotation marks even when quoting is not otherwise required.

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

### -Argument

Specifies the argument text.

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

### None

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
