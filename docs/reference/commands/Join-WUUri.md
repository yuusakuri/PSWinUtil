---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Join-WUUri
---

# Join-WUUri

## SYNOPSIS

Resolves a relative URI against a base URI.

## SYNTAX

### __AllParameterSets

```
Join-WUUri [-BaseUri] <uri[]> [-RelativeUri] <string> [<CommonParameters>]
```

## DESCRIPTION

Uses System.Uri resolution to combine an absolute base URI and a relative URI. Slash handling and parent segments follow System.Uri behavior.

## EXAMPLES

### Example 1

```powershell
Join-WUUri -BaseUri 'https://example.test/api/' -RelativeUri '../status'
```

Returns a System.Uri for https://example.test/status.

### Example 2

```powershell
Join-WUUri -BaseUri '/api/' -RelativeUri 'status'
```

Reports an error because BaseUri is not absolute.

## PARAMETERS

### -BaseUri

Specifies one or more absolute base URIs.

```yaml
Type: System.Uri[]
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

### -RelativeUri

Specifies the relative URI to resolve against each base URI.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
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

### System.Uri

## OUTPUTS

### System.Uri

## NOTES

## RELATED LINKS
