---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUPSStringLiteral
---

# ConvertTo-WUPSStringLiteral

## SYNOPSIS

Converts strings to PowerShell string literals.

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUPSStringLiteral [-InputObject] <string[]> [-QuoteType <string>] [<CommonParameters>]
```

## DESCRIPTION

Converts strings to PowerShell string literals using the specified quote type. The default quote type is Single.

## EXAMPLES

### Example 1

```powershell
ConvertTo-WUPSStringLiteral -InputObject "don't"
```

Returns a single-quoted PowerShell string literal.

### Example 2

```powershell
ConvertTo-WUPSStringLiteral -InputObject '$HOME' -QuoteType Double
```

Returns a double-quoted PowerShell string literal while preserving the original string value.

### Example 3

```powershell
'first', '', 'third' | ConvertTo-WUPSStringLiteral
```

Converts each string received from the pipeline.

## PARAMETERS

### -InputObject

Specifies one or more strings to convert.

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
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -QuoteType

Specifies the quote type used for the string literal. Valid values are Single and Double.

```yaml
Type: System.String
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
