---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Resolve-WUPath
---

# Resolve-WUPath

## SYNOPSIS

Resolves PowerShell paths with optional single-result enforcement.

## SYNTAX

### Path (Default)

```
Resolve-WUPath [-Path] <string[]> [-Relative] [-Credential <pscredential>] [-DenyMultiplePaths]
 [<CommonParameters>]
```

### LiteralPath

```
Resolve-WUPath -LiteralPath <string[]> [-Relative] [-Credential <pscredential>] [-DenyMultiplePaths]
 [<CommonParameters>]
```

## DESCRIPTION

Wraps Resolve-Path and preserves its wildcard, literal path, pipeline, relative path, and credential behavior. DenyMultiplePaths requires the complete invocation to resolve to exactly one result.

## EXAMPLES

### Example 1

```powershell
Resolve-WUPath -Path '.\certificates\*.pem'
```

Returns every matching certificate path.

### Example 2

```powershell
Resolve-WUPath -Path '.\certificates\*.pem' -DenyMultiplePaths
```

Returns the matching certificate path when exactly one file matches and reports an error otherwise.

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
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DenyMultiplePaths

Requires the complete invocation to resolve to exactly one path. No result raises ItemNotFoundException, and more than one result raises ArgumentException.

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

Specifies one or more paths to resolve without wildcard interpretation.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PSPath
- LP
ParameterSets:
- Name: LiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Path

Specifies one or more paths to resolve. Wildcards are supported.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: true
Aliases: []
ParameterSets:
- Name: Path
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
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

### System.String

## OUTPUTS

### System.Management.Automation.PathInfo

### System.String

## NOTES

## RELATED LINKS
