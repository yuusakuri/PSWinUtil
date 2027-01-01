---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Assert-WUPSScript
---

# Assert-WUPSScript

## SYNOPSIS

Throws when a PowerShell script has syntax errors.

## SYNTAX

### Script (Default)

```
Assert-WUPSScript [-Script] <string[]> [<CommonParameters>]
```

### Path

```
Assert-WUPSScript [-Path] <string[]> [<CommonParameters>]
```

### LiteralPath

```
Assert-WUPSScript -LiteralPath <string[]> [<CommonParameters>]
```

## DESCRIPTION

Uses Test-WUPSScript with the parser from the current PowerShell process. Parser errors are reported as an error. Successful checks produce no output.

## EXAMPLES

### Example 1

```powershell
Assert-WUPSScript -Path '.\install.ps1'
```

Completes without output when install.ps1 has valid syntax.

### Example 2

```powershell
Assert-WUPSScript -Script 'if ('
```

Reports the parser errors for the incomplete statement.

### Example 3

```powershell
Assert-WUPSScript -LiteralPath '.\install[local].ps1'
```

Completes without output when the exact script file has valid syntax.

## PARAMETERS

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

### None

## NOTES

## RELATED LINKS
