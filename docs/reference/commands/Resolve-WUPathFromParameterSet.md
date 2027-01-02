---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Resolve-WUPathFromParameterSet
---

# Resolve-WUPathFromParameterSet

## SYNOPSIS

Resolves paths selected by a parameter set.

## SYNTAX

### __AllParameterSets

```
Resolve-WUPathFromParameterSet [-ParameterSetName] <string> [[-Path] <string[]>]
 [[-LiteralPath] <string[]>] [[-PathSetName] <string[]>] [[-LiteralPathSetName] <string[]>]
 [[-Credential] <pscredential>] [-Relative] [-DenyMultiplePaths] [<CommonParameters>]
```

## DESCRIPTION

Selects Path or LiteralPath from an active parameter set name and resolves the selected values with Resolve-WUPath. Multiple custom parameter set names can select each path parameter.

## EXAMPLES

### Example 1

```powershell
Resolve-WUPathFromParameterSet -ParameterSetName 'Path' -Path '.\scripts\*.ps1'
```

Resolves the scripts selected by Path.

### Example 2

```powershell
$parameters = @{
    ParameterSetName = 'DestinationLiteralPath'
    LiteralPath = '.\output[1].txt'
    PathSetName = 'SourcePath', 'DestinationPath'
    LiteralPathSetName = 'SourceLiteralPath', 'DestinationLiteralPath'
    DenyMultiplePaths = $true
}
Resolve-WUPathFromParameterSet @parameters
```

Resolves exactly one literal path by using multiple custom parameter set names.

## PARAMETERS

### -Credential

Specifies credentials that a provider supports when resolving paths.

```yaml
Type: System.Management.Automation.PSCredential
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DenyMultiplePaths

Requires the selected values to resolve to exactly one path.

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

### -LiteralPath

Specifies one or more paths to resolve without wildcard interpretation when the active set matches LiteralPathSetName.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PSPath
- LP
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LiteralPathSetName

Specifies one or more parameter set names that select LiteralPath. The default value is LiteralPath.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ParameterSetName

Specifies the active parameter set name.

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

### -Path

Specifies one or more paths to resolve when the active set matches PathSetName. Wildcards are supported.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: true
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

### -PathSetName

Specifies one or more parameter set names that select Path. The default value is Path.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Relative

Returns each resolved path relative to the current location.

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

### None

## OUTPUTS

### System.Management.Automation.PathInfo

### System.String

## NOTES

## RELATED LINKS
