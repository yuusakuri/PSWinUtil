---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WURegistrySetting
---

# Get-WURegistrySetting

## SYNOPSIS

Gets a Windows registry setting state.

## SYNTAX

### __AllParameterSets

```
Get-WURegistrySetting [-Name] <string[]> [-Scope <string[]>] [<CommonParameters>]
```

## DESCRIPTION

Gets the state of a named registry setting in one or more scopes. Auto selects the User target before the Machine target. The result is an option name, NotConfigured, or Mixed.

## EXAMPLES

### Example 1

```powershell
Get-WURegistrySetting -Name 'DarkMode' -Scope User
```

Gets the current DarkMode setting state for the current user.

### Example 2

```powershell
Get-WURegistrySetting -Name 'DarkMode' -Scope User, Machine
```

Gets the current DarkMode setting state for the User and Machine scopes.

## PARAMETERS

### -Name

Specifies one or more registry setting names from the distributed setting data.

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
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Scope

Specifies one or more of Auto, User, and Machine. Auto cannot be combined with another scope. The default value is Auto.

```yaml
Type: System.String[]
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

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
