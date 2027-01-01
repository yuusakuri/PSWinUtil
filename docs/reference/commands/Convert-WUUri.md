---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Convert-WUUri
---

# Convert-WUUri

## SYNOPSIS

Converts a URI by removing selected components.

## SYNTAX

### __AllParameterSets

```
Convert-WUUri [-Uri] <uri[]> [-WithoutQuery] [-WithoutFragment] [<CommonParameters>]
```

## DESCRIPTION

Uses System.UriBuilder to create a new URI without the selected query or fragment. The input URI is not changed.

## EXAMPLES

### Example 1

```powershell
Convert-WUUri -Uri 'https://example.test/items?q=one#top' -WithoutQuery
```

Returns a URI without the query and keeps the fragment.

### Example 2

```powershell
Convert-WUUri -Uri 'https://example.test/items'
```

Reports an error because no conversion was selected.

## PARAMETERS

### -Uri

Specifies one or more absolute URIs to convert.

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

### -WithoutFragment

Removes the fragment component.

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

### -WithoutQuery

Removes the query component.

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
