---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Disable-WUCommandOverride
---

# Disable-WUCommandOverride

## SYNOPSIS

Disables command overrides.

## SYNTAX

### __AllParameterSets

```
Disable-WUCommandOverride [-Name] <string[]> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Removes the PSWinUtil proxy function of each requested command from the PowerShell session, so PowerShell resolves the command with its original cmdlet and its original defaults. Get-Content, Set-Content, Add-Content, and Out-File can be requested, on their own or together. A command that is already disabled is left as it is, and a command that is not requested is not changed.

## EXAMPLES

### Example 1

```powershell
Disable-WUCommandOverride -Name Get-Content
```

Resolves Get-Content with the original cmdlet.

### Example 2

```powershell
Disable-WUCommandOverride -Name Get-Content, Set-Content, Add-Content, Out-File
```

Resolves every overridden command with its original cmdlet.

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

### -Name

Specifies one or more of Get-Content, Set-Content, Add-Content, and Out-File.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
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

### System.String

## OUTPUTS

### None

## NOTES

## RELATED LINKS
