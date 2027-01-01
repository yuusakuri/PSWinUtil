---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Assert-WUPathProperty
---

# Assert-WUPathProperty

## SYNOPSIS

Validates resolved PowerShell paths against existence and item type requirements.

## SYNTAX

### Path (Default)

```
Assert-WUPathProperty [-Path] <string[]> [-Leaf] [-Container] [-AllowNonExisting]
 [<CommonParameters>]
```

### LiteralPath

```
Assert-WUPathProperty -LiteralPath <string[]> [-Leaf] [-Container] [-AllowNonExisting]
 [<CommonParameters>]
```

## DESCRIPTION

Tests PowerShell paths with Test-WUPathProperty and reports an error when a path does not match the selected provider item type. AllowNonExisting permits a missing path while still validating an existing path. Successful checks produce no output.

## EXAMPLES

### Example 1

```powershell
Assert-WUPathProperty -Path '.\settings.json' -Leaf
```

Completes without output when settings.json is a leaf item.

### Example 2

```powershell
Assert-WUPathProperty -Path '.\certificates\*.pem' -Leaf
```

Completes without output when every matching path is a leaf item.

### Example 3

```powershell
Assert-WUPathProperty -LiteralPath 'Env:\PATH' -Leaf
```

Completes without output because PATH is a leaf item in the Environment provider.

### Example 4

```powershell
Assert-WUPathProperty -Path '.\missing'
```

Reports an error because the path does not exist.

### Example 5

```powershell
Assert-WUPathProperty -Path '.\output' -Container -AllowNonExisting
```

Completes without output when output is missing or is an existing container item.

## PARAMETERS

### -AllowNonExisting

Permits a missing path. An existing path must still match the selected provider item type.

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

### -Container

Requires the path to identify a provider container item.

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

Requires the path to identify a provider leaf item.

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

Specifies one or more PowerShell paths to check without wildcard interpretation.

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

Specifies one or more PowerShell paths to check. Wildcards are supported.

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

### None

## NOTES

## RELATED LINKS
