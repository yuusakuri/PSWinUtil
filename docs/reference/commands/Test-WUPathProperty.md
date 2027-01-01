---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUPathProperty
---

# Test-WUPathProperty

## SYNOPSIS

Tests whether PowerShell paths exist and match optional item type requirements.

## SYNTAX

### Path (Default)

```
Test-WUPathProperty [-Path] <string[]> [-Leaf] [-Container] [<CommonParameters>]
```

### LiteralPath

```
Test-WUPathProperty -LiteralPath <string[]> [-Leaf] [-Container] [<CommonParameters>]
```

## DESCRIPTION

Expands wildcard Path values and returns a Boolean value for each resolved path. LiteralPath values are tested without wildcard interpretation. A missing path or an unmatched pattern returns false. An existing path can also be tested for its provider item type.

## EXAMPLES

### Example 1

```powershell
Test-WUPathProperty -Path '.\settings.json' -Leaf
```

Returns true when settings.json exists as a leaf item.

### Example 2

```powershell
Test-WUPathProperty -Path '.\certificates\*.pem' -Leaf
```

Returns one Boolean value for each matching leaf item.

### Example 3

```powershell
Test-WUPathProperty -LiteralPath 'Env:\PATH' -Leaf
```

Returns true because PATH is a leaf item in the Environment provider.

### Example 4

```powershell
Test-WUPathProperty -Path '.\missing'
```

Returns false when the path does not exist.

## PARAMETERS

### -Container

Tests whether the path identifies a provider container item.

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

### -Leaf

Tests whether the path identifies a provider leaf item.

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

Specifies one or more PowerShell paths to test without wildcard interpretation.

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

Specifies one or more PowerShell paths to test. Wildcards are supported.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: true
Aliases:
- FullName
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.String

## OUTPUTS

### System.Boolean

## NOTES

## RELATED LINKS
