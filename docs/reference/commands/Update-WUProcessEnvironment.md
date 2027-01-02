---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Update-WUProcessEnvironment
---

# Update-WUProcessEnvironment

## SYNOPSIS

Reloads Machine and User environment variables into the current PowerShell process.

## SYNTAX

### __AllParameterSets

```
Update-WUProcessEnvironment [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Updates the current PowerShell process from Machine and User environment variables. User values override Machine values with the same name. Expandable values use their respective Windows environment blocks. Machine and User PATH values are combined in that order. Variables that exist only in the current process are preserved.

## EXAMPLES

### Example 1

```powershell
Update-WUProcessEnvironment
```

Updates the current process environment from the persistent environment variables.

### Example 2

```powershell
Update-WUProcessEnvironment -WhatIf
```

Shows whether the current process environment would be updated.

## PARAMETERS

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -WhatIf

Shows what would happen if the cmdlet runs. The cmdlet is not run.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

### None

## NOTES

## RELATED LINKS
