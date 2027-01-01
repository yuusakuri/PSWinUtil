---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUPSScript
---

# Test-WUPSScript

## SYNOPSIS

Tests PowerShell script syntax.

## SYNTAX

### Script (Default)

```
Test-WUPSScript [-Script] <string[]> [-Detailed] [<CommonParameters>]
```

### Path

```
Test-WUPSScript [-Path] <string[]> [-Detailed] [<CommonParameters>]
```

### LiteralPath

```
Test-WUPSScript -LiteralPath <string[]> [-Detailed] [<CommonParameters>]
```

## DESCRIPTION

Uses the parser from the current PowerShell process to test a file or script text. Path permits wildcards, while LiteralPath uses an exact path. The default result is Boolean. Detailed results include the parser errors and their source locations.

## EXAMPLES

### Example 1

```powershell
Test-WUPSScript -Script 'Get-Item -Path .'
```

Returns true because the script text has valid syntax.

### Example 2

```powershell
Test-WUPSScript -Script 'if (' -Detailed
```

Returns a detailed result containing parser errors.

### Example 3

```powershell
Test-WUPSScript -LiteralPath '.\build[local].ps1'
```

Tests the exact script file without interpreting brackets as a wildcard pattern.

## PARAMETERS

### -Detailed

Returns an object containing IsValid, Input, and Errors instead of a Boolean value.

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

Specifies one or more PowerShell script files to parse without wildcard interpretation.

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

Specifies one or more PowerShell script files to parse. Wildcards are supported.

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
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Script

Specifies PowerShell script text to parse.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Command
ParameterSets:
- Name: Script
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

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
