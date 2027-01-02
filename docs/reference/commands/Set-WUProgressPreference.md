---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Set-WUProgressPreference
---

# Set-WUProgressPreference

## SYNOPSIS

Sets the progress preference of the current PowerShell session.

## SYNTAX

### __AllParameterSets

```
Set-WUProgressPreference [-Value] <ActionPreference> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Assigns the requested value to the global ProgressPreference variable, so every command in the current PowerShell session follows it. SilentlyContinue stops the progress bar, which removes the substantial rendering cost that Windows PowerShell 5.1 adds to commands such as Invoke-WebRequest. Assigning ProgressPreference inside a script reaches only that script and the commands it calls, so this command is the way to change the whole session at once.

## EXAMPLES

### Example 1

```powershell
Set-WUProgressPreference -Value SilentlyContinue
```

Stops the progress bar for the current PowerShell session.

### Example 2

```powershell
Set-WUProgressPreference -Value Continue
```

Shows the progress bar again for the current PowerShell session.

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

### -Value

Specifies a PowerShell action preference such as SilentlyContinue or Continue.

```yaml
Type: System.Management.Automation.ActionPreference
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
