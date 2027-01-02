---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUNativeCommandArgument
---

# ConvertTo-WUNativeCommandArgument

## SYNOPSIS

Converts values for native command arguments.

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUNativeCommandArgument [-Argument] <string[]> [<CommonParameters>]
```

## DESCRIPTION

Preserves an empty native command argument in Windows PowerShell by returning an explicit pair of quotation marks. Other values and PowerShell editions are returned unchanged.

## EXAMPLES

### Example 1

```powershell
ConvertTo-WUNativeCommandArgument -Argument ''
```

Returns an argument representation that preserves an empty value.

### Example 2

```powershell
'first', '', 'third' | ConvertTo-WUNativeCommandArgument
```

Converts each argument value received from the pipeline.

## PARAMETERS

### -Argument

Specifies one or more native command argument values to convert.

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
