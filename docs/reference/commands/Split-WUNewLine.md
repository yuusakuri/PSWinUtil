---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Split-WUNewLine
---

# Split-WUNewLine

## SYNOPSIS

Splits text into lines at LF or CRLF newlines.

## SYNTAX

### __AllParameterSets

```
Split-WUNewLine [-InputObject] <string> [<CommonParameters>]
```

## DESCRIPTION

Accepts text from the pipeline or InputObject and writes one string for each line. Empty lines, including an empty final line, are preserved.

## EXAMPLES

### Example 1

```powershell
$result.StandardOutput | Split-WUNewLine
```

Splits captured command output into lines.

## PARAMETERS

### -InputObject

Specifies the text to split into lines.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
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

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
